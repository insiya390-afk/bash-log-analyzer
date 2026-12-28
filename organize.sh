#!/bin/bash

dir="${1:-$HOME/downloads/scripts}"
for file in "$dir"/*
do
   if [[ -f "$file" ]];then
      echo "Processing File: $file"
	if [[ "$file" =~ [0-9]{4}-[0-9]{2}-[0-9]{2} ]];then
            folder="$dir/${BASH_REMATCH[0]}"
            mkdir  -p "$folder"
            mv -n "$file" "$folder"
            echo "created folder $folder"
        fi
    fi
done
