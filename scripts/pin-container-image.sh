#!/usr/bin/env bash
#
# Pint een container image in een docker compose-bestand op de nieuwste
# <versie>-<tijdstempel> tag (bijv. 0.0.1-20261121083200).
#
# De versie wordt gelezen uit het label org.opencontainers.image.version van
# het image met tag 'latest'. Daarna wordt gecontroleerd dat de tag met die
# versie bestaat en naar hetzelfde image wijst als 'latest' (zelfde digest).
# Pas dan wordt de regel 'image: <image>:<tag>' in het compose-bestand
# aangepast. Een tweede run zonder nieuw image verandert niets.
#
# Usage:
#   scripts/pin-container-image.sh <image> <compose-bestand>
#   scripts/pin-container-image.sh --help
#
# Argumenten:
#   <image>           bijv. ghcr.io/brp-api/brp-api-gebeurtenissen
#   <compose-bestand> bijv. .docker/gebeurtenissen.yml
#
# Output (stdout): één regel '<image> <oude tag> <nieuwe tag>', bedoeld voor
# de pull request-beschrijving. Meldingen gaan naar stderr.
#
# Vereisten:
#   - skopeo, ingelogd op het register als het image privé is
#     (skopeo login ghcr.io). Staat standaard op GitHub's ubuntu-latest.
#   - Windows: alleen via WSL. Voor skopeo is geen Windows-pakket, dus
#     Git Bash werkt niet.
#
# Exit codes:
#   0  gepind, of stond al op de nieuwste versie
#   1  fout (zie melding op stderr)

# Stop met een duidelijke melding als het script met 'sh' wordt gestart: de
# Bash-syntax hieronder geeft in sh een onbegrijpelijke fout. Deze check
# gebruikt daarom alleen gewone sh-syntax.
case "${BASH_VERSION:-}:${SHELLOPTS:-}" in
  :* | *posix*) # geen Bash, of Bash in POSIX-modus
    echo "error: start dit script met bash, niet met sh: bash $0" >&2
    exit 1
    ;;
  *) ;; # Bash, niet in POSIX-modus: ga verder
esac

# -e: stop bij de eerste mislukte opdracht.
# -u: een niet-bestaande variabele is een fout (vangt typefouten).
# -o pipefail: een pipe faalt als één van de opdrachten erin faalt, niet
#     alleen de laatste.
set -euo pipefail

readonly VERSION_LABEL="org.opencontainers.image.version"
# <major>.<minor>.<patch>-<jjjjmmdduummss>, bijv. 0.0.1-20261121083200.
readonly VERSION_PATTERN='^[0-9]+\.[0-9]+\.[0-9]+-[0-9]{14}$'

#######################################
# Toont de header van dit script als hulptekst.
# Arguments:
#   None
# Outputs:
#   Hulptekst op stdout.
#######################################
usage() {
  # Druk de commentaarregels vanaf regel 3 af tot de eerste lege regel, en
  # haal het '# ' of '#' aan het begin weg.
  awk 'NR > 2 && /^$/ { exit } NR > 2 { sub(/^# ?/, ""); print }' "$0"
}

#######################################
# Drukt een foutmelding af en stopt het script.
# Arguments:
#   De melding; meerdere argumenten worden met spaties samengevoegd.
# Outputs:
#   'error: <melding>' op stderr.
# Returns:
#   Komt niet terug: exit 1.
#######################################
die() {
  # $* plakt alle argumenten aan elkaar; >&2 stuurt naar stderr.
  echo "error: $*" >&2
  exit 1
}

#######################################
# Leest één veld van een image via 'skopeo inspect'.
# Arguments:
#   Volledige image-referentie, bijv. ghcr.io/brp-api/x:latest.
#   Go-template voor --format, bijv. '{{.Digest}}'.
# Outputs:
#   De waarde op stdout.
# Returns:
#   0 bij succes, anders de exit code van skopeo.
#######################################
inspect_image() {
  local ref="$1"
  local format="$2"
  skopeo inspect --format "${format}" "docker://${ref}"
}

#######################################
# Zoekt de huidige tag van een image in een compose-bestand.
# Arguments:
#   Image zonder tag.
#   Pad naar het compose-bestand.
# Outputs:
#   De huidige tag op stdout (bijv. 'latest').
# Returns:
#   0 als gevonden, 1 als er geen regel 'image: <image>:<tag>' is.
#######################################
current_tag() {
  local image="$1"
  local file="$2"
  local line
  local trimmed
  local prefix="image: ${image}:"

  # IFS= en -r: lees de regel letterlijk, zonder spaties of backslashes aan
  # te passen.
  while IFS= read -r line; do
    # Haal een Windows-regeleinde (\r) weg.
    line="${line%$'\r'}"
    # Haal de inspringing weg: '${line%%[![:space:]]*}' is alles tot het
    # eerste niet-spatie-teken, en dat stuk knippen we van de voorkant af.
    # '    image: x:latest' -> 'image: x:latest'
    trimmed="${line#"${line%%[![:space:]]*}"}"
    if [[ "${trimmed}" == "${prefix}"* ]]; then
      # 'image: x:latest' -> 'latest'
      echo "${trimmed#"${prefix}"}"
      return 0
    fi
  done < "${file}"
  return 1
}

#######################################
# Vervangt de tag van een image in een compose-bestand.
# Arguments:
#   Image zonder tag.
#   Nieuwe tag.
#   Pad naar het compose-bestand.
# Outputs:
#   Schrijft het aangepaste bestand.
#######################################
replace_tag() {
  local image="$1"
  local tag="$2"
  local file="$3"
  local tmp

  # Niet 'sed -i': dat werkt anders op macOS (BSD) dan op Linux (GNU).
  # Daarom naar een tijdelijk bestand schrijven en dat terugzetten.
  tmp="$(mktemp)"
  # awk vergelijkt met index() op letterlijke tekst, zodat de punten in de
  # image-naam niet als regex-joker worden gelezen. De inspringing blijft
  # behouden.
  awk -v prefix="image: ${image}:" -v new="image: ${image}:${tag}" '
    {
      indent = $0
      sub(/[^ \t].*$/, "", indent)
      rest = substr($0, length(indent) + 1)
      if (index(rest, prefix) == 1) {
        print indent new
      } else {
        print
      }
    }
  ' "${file}" > "${tmp}" || {
    rm -f "${tmp}"
    die "kon ${file} niet aanpassen"
  }
  # 'cat >' in plaats van 'mv' houdt de rechten van het origineel.
  cat "${tmp}" > "${file}"
  rm -f "${tmp}"
}

main() {
  if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage
    exit 0
  fi
  # $# is het aantal argumenten.
  if (( $# != 2 )); then
    usage >&2
    die "verwacht 2 argumenten: <image> <compose-bestand>"
  fi

  local image="$1"
  local file="$2"
  local version
  local latest_digest
  local version_digest
  local old_tag

  command -v skopeo > /dev/null \
    || die "skopeo niet gevonden. Installeer met 'brew install skopeo'" \
      "(macOS) of 'sudo apt install skopeo' (Linux). Windows: draai" \
      "dit script in WSL en installeer skopeo daar met apt."
  [[ -f "${file}" ]] || die "bestand niet gevonden: ${file}"
  if [[ "${image}" == *:* || "${image}" == *@* ]]; then
    die "geef het image zonder tag of digest op: ${image}"
  fi
  old_tag="$(current_tag "${image}" "${file}")" \
    || die "geen regel 'image: ${image}:<tag>' in ${file}"

  # index geeft '<no value>' als het label ontbreekt; dat valt hieronder
  # door de patrooncheck.
  version="$(inspect_image "${image}:latest" \
    "{{ index .Labels \"${VERSION_LABEL}\" }}")" \
    || die "kon ${image}:latest niet lezen (ingelogd op het register?)"
  if [[ ! "${version}" =~ ${VERSION_PATTERN} ]]; then
    die "label ${VERSION_LABEL} van ${image}:latest is '${version}';" \
      "verwacht <versie>-<tijdstempel>, bijv. 0.0.1-20261121083200"
  fi

  # Controleer dat de versie-tag bestaat en hetzelfde image is als 'latest'.
  latest_digest="$(inspect_image "${image}:latest" '{{.Digest}}')" \
    || die "kon de digest van ${image}:latest niet lezen"
  version_digest="$(inspect_image "${image}:${version}" '{{.Digest}}')" \
    || die "tag ${image}:${version} bestaat niet"
  if [[ "${latest_digest}" != "${version_digest}" ]]; then
    die "${image}:${version} (${version_digest}) is niet hetzelfde image" \
      "als ${image}:latest (${latest_digest})"
  fi

  if [[ "${old_tag}" == "${version}" ]]; then
    echo "${image} staat al op ${version}" >&2
  else
    replace_tag "${image}" "${version}" "${file}"
    echo "${image}: ${old_tag} -> ${version} in ${file}" >&2
  fi
  echo "${image} ${old_tag} ${version}"
}

main "$@"
