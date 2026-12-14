#!/usr/bin/env bash
#
# Werkt vanuit elke map, ook vanuit de terminal van een IDE: ga eerst naar de
# root van de repository (de map boven scripts/). $0 is het pad van dit script.
# Windows: draai met Git Bash.
cd "$(dirname "$0")/.." || exit 1

npx redocly lint ./specificaties/abonnementen-service/resolved/openapi.yaml
npx redocly lint ./specificaties/gebeurtenissen-bevragen-service/resolved/openapi.yaml
npx redocly lint ./specificaties/gebeurtenissen-publiceren-service/resolved/openapi.yaml
npx redocly lint ./specificaties/mutatie-service/resolved/openapi.yaml
