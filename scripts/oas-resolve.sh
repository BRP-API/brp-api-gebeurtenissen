#!/usr/bin/env bash
#
# Werkt vanuit elke map, ook vanuit de terminal van een IDE: ga eerst naar de
# root van de repository (de map boven scripts/). $0 is het pad van dit script.
# Windows: draai met Git Bash.
cd "$(dirname "$0")/.." || exit 1

npx redocly bundle ./specificaties/gebeurtenissen-publiceren-service/openapi.yaml -o ./specificaties/gebeurtenissen-publiceren-service/resolved/openapi.yaml
npx redocly bundle ./specificaties/gebeurtenissen-bevragen-service/openapi.yaml -o ./specificaties/gebeurtenissen-bevragen-service/resolved/openapi.yaml
npx redocly bundle ./specificaties/abonnementen-en-bevragen/openapi.yaml -o ./specificaties/abonnementen-en-bevragen/resolved/openapi.yaml
npx redocly bundle ./specificaties/abonnementen-service/openapi.yaml -o ./specificaties/abonnementen-service/resolved/openapi.yaml
npx redocly bundle ./specificaties/mutatie-service/openapi.yaml -o ./specificaties/mutatie-service/resolved/openapi.yaml
