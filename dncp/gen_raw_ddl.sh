#!/bin/bash
# Genera el DDL de la capa raw: una tabla por CSV, todas las columnas como text
set -euo pipefail
year="${1:?Usage: $0 <year>}"
tables=(main awards awards_suppliers parties)

echo "CREATE SCHEMA IF NOT EXISTS raw;"
for t in "${tables[@]}"; do
  echo
  echo "DROP TABLE IF EXISTS raw.$t;"
  echo "CREATE TABLE raw.$t ("
  head -1 "data/$year/$t.csv" | tr ',' '\n' | sed 's/.*/  "&" text/' | paste -sd ',' | sed 's/,/,\n/g'
  echo ");"
done
