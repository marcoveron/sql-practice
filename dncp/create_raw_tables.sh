#!/bin/bash

declare -a tables=("main" "awards_suppliers" "parties")

if [ -z "$1" ]; then
  echo "Please indicate the year as an argument when executing this script..." >&2
  exit 1;
fi

for i in "${tables[@]}"
do
	columns=$(head -1 data/$1/$i.csv | sed 's/,/ TEXT,/g')
	echo "DROP TABLE IF EXISTS raw.$i;"
	echo "CREATE TABLE raw.$i ($columns TEXT);"
done
