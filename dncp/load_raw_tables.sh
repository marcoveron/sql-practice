#!/bin/bash

declare -a tables=("main" "awards_suppliers" "parties" "awards")

if [ -z "$1" ]; then
  echo "Please indicate the year as an argument when executing this script..." >&2
  exit 1;
fi

for i in "${tables[@]}"
do
	echo "TRUNCATE raw.$i;"
	echo "\copy raw.$i FROM '/data/$1/$i.csv' WITH (FORMAT csv, HEADER true);"
	echo "SELECT '$i' AS tabla, count(*) FROM raw.$i;"
done

