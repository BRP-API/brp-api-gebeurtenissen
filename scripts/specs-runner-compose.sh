#!/usr/bin/env bash
#
# docker compose met de bestanden van de keten van brp-specs-runner. Alle argumenten gaan door naar docker compose.
# Deze keten staat los van die van de oude e2e-features (scripts/containers-start.sh):
#   - .docker/brp-keycloak.yml in plaats van .docker/keycloak.yml;
#   - .docker/specs-runner.yml met de specs-runner en een eigen versie van de gebeurtenissen-API.
# Lokaal kan maar één van de twee ketens tegelijk draaien: de containers hebben dezelfde namen.
#
# Usage:
#   scripts/specs-runner-compose.sh <argumenten voor docker compose>
#
# Voorbeelden:
#   scripts/specs-runner-compose.sh ps
#   scripts/specs-runner-compose.sh logs gebeurtenissen
#
# Werkt vanuit elke map, ook vanuit de terminal van een IDE: ga eerst naar de root van de repository (de map boven
# scripts/). $0 is het pad van dit script. Windows: draai met Git Bash.

set -euo pipefail

cd "$(dirname "$0")/.."

docker compose \
  -f ./.docker/axon.yml \
  -f ./.docker/db.yml \
  -f ./.docker/brp-keycloak.yml \
  -f ./.docker/gebeurtenissen-mutatie-service.yml \
  -f ./.docker/gebeurtenissen.yml \
  -f ./.docker/specs-runner.yml \
  "$@"
