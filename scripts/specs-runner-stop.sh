#!/usr/bin/env bash
#
# Stopt de keten van brp-specs-runner en verwijdert de volumes (zie scripts/specs-runner-compose.sh).
#
# Werkt vanuit elke map, ook vanuit de terminal van een IDE: ga eerst naar de root van de repository (de map boven
# scripts/). $0 is het pad van dit script. Windows: draai met Git Bash.

set -euo pipefail

cd "$(dirname "$0")/.."

./scripts/specs-runner-compose.sh down --volumes
