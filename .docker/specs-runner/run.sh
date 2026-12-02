#!/bin/sh
#
# Entrypoint van het specs-runner image van brp-api-gebeurtenissen. Kiest
# welke features draaien en start cucumber-js uit het base image.
#
# Usage:
#   docker run <image> [scope] [cucumber-js-argumenten...]
#   scripts/specs-run.sh [scope] [cucumber-js-argumenten...]
#
# Scopes (de tag op Functionaliteit of Scenario):
#   all             alle features in het image (standaard)
#   mutatie-api     features met @mutatie-api
#   publiceren-api  features met @publiceren-api
#   abonneren-api   features met @abonneren-api
# Scenario's met @to-do, @skip-verify of @skip draaien bij een scope niet.
#
# Een feature-pad draait precies wat je opgeeft, zonder scope en zonder
# tagfilter:
#   features/mutatie-service/registreren-van-adres.feature
#   features/mutatie-service/registreren-van-adres.feature:12   (één scenario)
#
# Profielen van het base image, te combineren met een scope of een pad:
#   -p debug   elke stap, met de requests en responses
#   -p mock    tegen de mutatie-service-mock (zet ook MUTATIE_BASE_URL en
#              TOKEN_URL; scripts/specs-run.sh --mock doet dat)
#
# Voorbeelden:
#   mutatie-api -p debug
#   -p debug features/mutatie-service/registreren-van-adres.feature:12
#
# Welke features in het image zitten:
#   .docker/specs-runner.Dockerfile.dockerignore
#
# Exitcodes:
#   0  alle scenario's geslaagd
#   1  minstens één scenario gefaald of undefined (exitcode van cucumber-js)
#   2  onbekende scope

# POSIX sh, geen bash: het base image (Alpine) heeft geen bash. Daarom ook
# geen arrays; de argumenten blijven in "$@".

# -e: stop bij de eerste mislukte opdracht
# -u: een niet-gezette variabele gebruiken is een fout
set -eu

# De entrypoint van het base image. --config is relatief aan de werkmap
# /specs (zie de Dockerfile van brp-specs-runner).
readonly CUCUMBER="/app/node_modules/.bin/cucumber-js"
readonly CONFIG="../app/cucumber.mjs"
readonly SCOPES="all mutatie-api publiceren-api abonneren-api"
# Scenario's die (nog) niet kunnen slagen.
readonly NIET_KLAAR="not @to-do and not @skip-verify and not @skip"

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
  awk 'NR > 2 && /^#/ { sub(/^# ?/, ""); print; next } NR > 2 { exit }' "$0"
}

#######################################
# Is het argument een feature-pad (met of zonder :regel)?
# Arguments:
#   $1 een argument van de command line.
# Returns:
#   0 als het een feature-pad is, anders 1.
#######################################
is_feature_path() {
  case "$1" in
    features/* | *.feature | *.feature:*) return 0 ;;
    *) return 1 ;;
  esac
}

#######################################
# Lees de scope, bepaal het tagfilter en start cucumber-js.
# Globals:
#   CUCUMBER, CONFIG, SCOPES, NIET_KLAAR
# Arguments:
#   De argumenten van het image.
# Returns:
#   De exitcode van cucumber-js, of 2 bij een onbekende scope.
#######################################
main() {
  scope="all"

  # ${1:-}: het eerste argument, of leeg als er geen argumenten zijn
  # (anders faalt set -u). $# is het aantal argumenten; shift haalt het
  # eerste weg, zodat "$@" daarna alleen de cucumber-js-argumenten bevat.
  case "${1:-}" in
    -h | --help)
      usage
      exit 0
      ;;
    all | mutatie-api | publiceren-api | abonneren-api)
      scope="$1"
      shift
      ;;
    "" | -*) ;; # geen scope opgegeven: all
    *)
      is_feature_path "$1" \
        || die "onbekende scope '$1'. Kies uit: ${SCOPES}," \
          "of geef een feature-pad op (features/...). Zie --help."
      ;;
  esac

  # Een feature-pad ergens in de argumenten (ook na -p debug): draai
  # precies dat, zonder tagfilter.
  for arg in "$@"; do
    if is_feature_path "${arg}"; then
      scope=""
    fi
  done

  # exec vervangt dit script door cucumber-js, zodat de exitcode van
  # cucumber-js de exitcode van de container wordt.
  case "${scope}" in
    "") exec "${CUCUMBER}" --config "${CONFIG}" "$@" ;;
    all) exec "${CUCUMBER}" --config "${CONFIG}" --tags "${NIET_KLAAR}" "$@" ;;
    *)
      exec "${CUCUMBER}" --config "${CONFIG}" \
        --tags "@${scope} and ${NIET_KLAAR}" "$@"
      ;;
  esac
}

main "$@"
