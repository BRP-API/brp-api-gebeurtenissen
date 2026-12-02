#!/usr/bin/env bash
#
# Draait de features van deze repository met het specs-runner image
# (ghcr.io/brp-api/brp-api-gebeurtenissen-specs-runner), via
# .docker/specs-runner.yml. De features zitten in het image: bouw het
# opnieuw (--build) na een wijziging in features/.
#
# Usage:
#   scripts/specs-run.sh [opties] [scope] [cucumber-js-argumenten...]
#
# Voorbeelden:
#   scripts/specs-run.sh --build mutatie-api
#   scripts/specs-run.sh --mock mutatie-api -p debug
#   scripts/specs-run.sh -p debug \
#     features/mutatie-service/registreren-van-adres.feature:12
#
# Opties (voor de scope):
#   --build  Bouw het image eerst (features uit
#            .docker/specs-runner.Dockerfile.dockerignore).
#   --mock   Tegen de mutatie-service-mock: zet MUTATIE_BASE_URL en
#            TOKEN_URL naar de mock (als ze niet al gezet zijn) en geeft
#            -p mock door. Start de mock zelf eerst, in
#            brp-shared-test-containers:
#            docker compose -f .docker/mutatie-service-mock.yml up -d --wait
#   --       Alles hierna gaat ongewijzigd naar het image.
#   -h, --help  Toon deze hulp.
#
# Scopes: all (standaard), mutatie-api, publiceren-api, abonneren-api.
# Een feature-pad (features/...feature[:regel]) draait precies dat. Alle
# scopes en profielen: scripts/specs-run.sh -- --help
#
# Omgevingsvariabelen: zie .docker/specs-runner.yml (o.a. MUTATIE_BASE_URL,
# OPRUIMEN_VIA, SPECS_RUNNER_VERSION). Rapporten: test-reports/cucumber-js/.
#
# Vereisten:
#   bash 3.2+ en Docker met Docker Compose v2. Windows: draai via Git Bash of
#   WSL (bash scripts/specs-run.sh ...).
#
# Exitcodes:
#   0  alle scenario's geslaagd
#   1  minstens één scenario gefaald (exitcode van cucumber-js)
#   2  Docker, Compose of het image ontbreekt, een onbekende optie of scope

# Stop met een duidelijke melding als het script met 'sh' wordt gestart.
# Deze check gebruikt alleen gewone sh-syntax, zodat ook sh hem begrijpt.
case "${BASH_VERSION:-}:${SHELLOPTS:-}" in
  :* | *posix*) # helemaal geen Bash, of Bash in POSIX-modus
    echo "error: run this script with bash, not sh: bash $0" >&2
    exit 2
    ;;
  *) ;; # Bash, niet in POSIX-modus: ga door
esac

# -e: stop bij de eerste mislukte opdracht
# -u: een niet-gezette variabele gebruiken is een fout
# -o pipefail: een pipe faalt als één van de opdrachten erin faalt
set -euo pipefail

# De root van deze repository: de map boven scripts/. $(dirname ...) geeft
# de map van dit script, ook als je het van elders aanroept; cd + pwd maakt
# er een absoluut pad van (readlink -f bestaat niet op oudere macOS).
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
readonly REPO_ROOT
readonly COMPOSE_FILE="${REPO_ROOT}/.docker/specs-runner.yml"
readonly IMAGE="ghcr.io/brp-api/brp-api-gebeurtenissen-specs-runner:latest"
readonly MOCK_URL="http://mutatie-service-mock:8080"
readonly MOCK_TOKEN_URL="${MOCK_URL}/realms/brp-api/protocol/openid-connect\
/token" # '\' + nieuwe regel: de string loopt door

#######################################
# Print een foutmelding en stop het script.
# Arguments:
#   De melding (meerdere argumenten worden met spaties samengevoegd).
# Outputs:
#   "error: <melding>" naar stderr.
#######################################
die() {
  echo "error: $*" >&2 # >&2 stuurt de uitvoer naar stderr
  exit 2
}

#######################################
# Print de helptekst: het commentaarblok bovenaan dit script.
# Outputs:
#   De helptekst naar stdout.
#######################################
usage() {
  # Sla regel 1-2 over (shebang en lege '#'), print daarna commentaarregels
  # zonder '# ' ervoor en stop bij de eerste regel die geen commentaar is.
  awk 'NR > 2 && /^#/ { sub(/^# ?/, ""); print; next } NR > 2 { exit }' \
    "${BASH_SOURCE[0]}"
}

#######################################
# Controleer of Docker draait en Compose v2 er is.
# Outputs:
#   Een foutmelding met wat je moet doen naar stderr.
# Returns:
#   0 als alles er is, anders stopt het script.
#######################################
check_docker() {
  # command -v: bestaat het commando? >/dev/null gooit de uitvoer weg.
  command -v docker >/dev/null \
    || die "docker niet gevonden. Installeer Docker Desktop (macOS," \
      "Windows) of Docker Engine (Linux)."
  # 2>&1: ook de foutmeldingen weggooien; alleen de exitcode telt.
  docker info >/dev/null 2>&1 \
    || die "Docker draait niet. Start Docker Desktop of de Docker-daemon."
  docker compose version >/dev/null 2>&1 \
    || die "'docker compose' (Compose v2) niet gevonden. Werk Docker bij."
}

#######################################
# Controleer of het image lokaal bestaat.
# Globals:
#   IMAGE
# Outputs:
#   Een foutmelding met hoe je het image bouwt naar stderr.
# Returns:
#   0 als het image er is, anders stopt het script.
#######################################
check_image() {
  docker image inspect "${IMAGE}" >/dev/null 2>&1 \
    || die "image ${IMAGE} niet gevonden. Bouw het met" \
      "scripts/specs-run.sh --build (het base image komt van ghcr.io:" \
      "docker login ghcr.io)."
}

#######################################
# Lees de opties, controleer de vereisten en draai het image.
# Globals:
#   COMPOSE_FILE, REPO_ROOT, MOCK_URL, MOCK_TOKEN_URL
# Arguments:
#   De argumenten van het script.
# Returns:
#   De exitcode van cucumber-js, of 2 bij een fout vooraf.
#######################################
main() {
  local build=false
  local mock=false
  local image_args=()

  # Opties lezen. $# is het aantal resterende argumenten, $1 het eerste;
  # shift haalt het eerste argument weg. De eerste niet-optie (de scope, een
  # feature-pad of -p) en alles daarna gaat naar het image.
  while (($# > 0)); do
    case "$1" in
      -h | --help)
        usage
        exit 0
        ;;
      --build)
        build=true
        shift
        ;;
      --mock)
        mock=true
        shift
        ;;
      --)
        shift
        break
        ;;
      --*)
        die "onbekende optie '$1' (zie --help). Een cucumber-js-optie geef" \
          "je mee na --, bijv.: scripts/specs-run.sh -- --dry-run"
        ;;
      *)
        break
        ;;
    esac
  done
  # "$@": de resterende argumenten, elk apart gequote (spaties blijven goed).
  image_args+=("$@")

  if [[ "${mock}" == true ]]; then
    # Alleen zetten als ze nog niet gezet zijn, zodat je ze kunt
    # overschrijven. ${VAR:=waarde} zet VAR als hij leeg is; ':' is een
    # commando dat niets doet, alleen de expansie telt. export: de
    # variabelen gaan mee naar docker compose (een kindproces).
    : "${MUTATIE_BASE_URL:=${MOCK_URL}}" "${TOKEN_URL:=${MOCK_TOKEN_URL}}"
    export MUTATIE_BASE_URL TOKEN_URL
    # Achteraan, want de scope moet het eerste argument zijn. De volgorde
    # van -p mock en -p debug maakt voor cucumber-js niet uit.
    image_args+=(-p mock)
  fi

  check_docker
  if [[ "${build}" == true ]]; then
    docker compose -f "${COMPOSE_FILE}" build
  fi
  check_image

  # De rapporten komen in test-reports/ in de root van deze repository
  # (REPORTS_DIR in de compose-file). Vooraf aanmaken: anders maakt Docker de
  # map op Linux aan als root, en kan de container er niet in schrijven.
  mkdir -p "${REPO_ROOT}/test-reports"

  # Op Linux draait de container met je eigen uid/gid, zodat je eigenaar
  # bent van de rapporten. Docker Desktop (macOS, Windows) regelt dat zelf.
  if [[ "$(uname -s)" == Linux ]]; then
    : "${HOST_UID:=$(id -u)}" "${HOST_GID:=$(id -g)}"
    export HOST_UID HOST_GID
  fi

  # Bash 3.2 met set -u ziet een leeg array als niet gezet; daarom eerst
  # tellen. exec vervangt dit script door docker compose, zodat de
  # exitcode van cucumber-js de exitcode van het script wordt.
  if ((${#image_args[@]} > 0)); then
    exec docker compose -f "${COMPOSE_FILE}" run --rm specs-runner \
      "${image_args[@]}"
  fi
  exec docker compose -f "${COMPOSE_FILE}" run --rm specs-runner
}

main "$@"
