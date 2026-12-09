#!/usr/bin/env bash
#
# Werkt vanuit elke map, ook vanuit de terminal van een IDE: ga eerst naar de
# root van de repository (de map boven scripts/). $0 is het pad van dit script.
# Windows: draai met Git Bash.
cd "$(dirname "$0")/.." || exit 1

CONTAINER_NAME="db"
DB_USER="root"
DB_NAME="rvig_haalcentraal_testdata"
DATA_FILE="scripts/sql/pl_en_adres.sql"
cat $DATA_FILE | docker exec -i --user $DB_USER $CONTAINER_NAME psql -U $DB_USER -d $DB_NAME
