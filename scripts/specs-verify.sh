#!/usr/bin/env bash
#
# Werkt vanuit elke map, ook vanuit de terminal van een IDE: ga eerst naar de
# root van de repository (de map boven scripts/). $0 is het pad van dit script.
# Windows: draai met Git Bash.
cd "$(dirname "$0")/.." || exit 1

EXIT_CODE=0

#npx cucumber-js -p Docs \
#                > /dev/null
#if [ $? -ne 0 ]; then EXIT_CODE=1; fi
#
#npx cucumber-js -p DocsIntegratie \
#                > /dev/null
#if [ $? -ne 0 ]; then EXIT_CODE=1; fi

npx cucumber-js -p EndToEnd \
                > /dev/null
if [ $? -ne 0 ]; then EXIT_CODE=1; fi

# Exit with error code if any command failed
exit $EXIT_CODE
