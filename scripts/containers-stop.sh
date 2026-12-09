#!/usr/bin/env bash
#
# Werkt vanuit elke map, ook vanuit de terminal van een IDE: ga eerst naar de
# root van de repository (de map boven scripts/). $0 is het pad van dit script.
# Windows: draai met Git Bash.
cd "$(dirname "$0")/.." || exit 1

docker compose \
    -f ./.docker/axon.yml \
    -f ./.docker/db.yml \
    -f ./.docker/keycloak.yml \
    -f ./.docker/gebeurtenissen-mutatie-service.yml \
    -f ./.docker/gebeurtenissen.yml \
    down --volumes
