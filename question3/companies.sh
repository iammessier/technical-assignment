#!/bin/bash

if [ -z "$1" ]; then
    echo "Please provide csv url"
    exit 1
fi

csv_url="$1"
csv_data=$(curl "$csv_url")

if [ $? -ne 0 ]; then
    echo "Failed to retrive data from $csv_url"
    exit 1
fi

echo "$csv_data" | awk -F',' 'NR > 1 {print $NF, $2, $5}'