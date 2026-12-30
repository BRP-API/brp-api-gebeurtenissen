#!/usr/bin/env bash
#
# Start de keten van brp-specs-runner (zie scripts/specs-runner-compose.sh), wacht tot de gebeurtenissen-API klaar is,
# en draait de features in de chapter-mappen met het image van brp-specs-runner. Scenario's met @wip worden
# overgeslagen. Stoppen met scripts/specs-runner-stop.sh.
#
# Usage:
#   scripts/specs-runner-verify.sh [argumenten voor cucumber-js]
#
# Zonder argumenten draait hij alle chapter-mappen. Met argumenten alleen wat je opgeeft, bijvoorbeeld:
#   scripts/specs-runner-verify.sh features/abonnees-beheren/abonnee-registreren.feature:10
#
# Werkt vanuit elke map, ook vanuit de terminal van een IDE: ga eerst naar de root van de repository (de map boven
# scripts/). $0 is het pad van dit script. Windows: draai met Git Bash.

set -euo pipefail

cd "$(dirname "$0")/.."

# De mappen met features voor de specs-runner. De oude e2e-features (features/e2e) horen er niet bij.
readonly CHAPTERS=(features/abonnees-beheren features/groepen-beheren features/gebeurtenissen-vragen)

readonly READINESS_URL="http://localhost:8002/actuator/health/readiness"

#######################################
# Wacht tot de gebeurtenissen-API klaar is, maximaal 3 minuten.
# Outputs:
#   Voortgang op stdout, een melding op stderr als de API niet op tijd klaar is.
# Returns:
#   0 als de API klaar is, anders 1.
#######################################
wacht_op_gebeurtenissen_api() {
  local response
  for _ in {1..90}; do
    response="$(curl -s "${READINESS_URL}" || true)"
    if [[ "${response}" == '{"status":"UP"}' ]]; then
      echo "De gebeurtenissen-API is klaar"
      return 0
    fi
    sleep 2
  done
  echo "error: de gebeurtenissen-API is niet op tijd klaar (${response})" >&2
  return 1
}

./scripts/specs-runner-compose.sh up -d
wacht_op_gebeurtenissen_api

if (($# == 0)); then
  set -- "${CHAPTERS[@]}"
fi
./scripts/specs-runner-compose.sh run --rm specs-runner --tags 'not @wip' "$@"
