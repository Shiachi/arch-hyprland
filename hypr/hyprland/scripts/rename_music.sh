#!/bin/bash

shopt -s nullglob

echo --- Reading files ---
loop_split=0

for cue_file in *.cue; do
    ((loop_split++))
    echo $loop_split

    unclean_cue="${cue_file%.*}"
    unsplit_flac=""

    for file in "$unclean_cue".*; do
        if [[ -f "$file" && "$file" != "$cue_file" && "$file" =~ \.(flac|wav)$ ]]; then
            unsplit_flac="$file"
            break
        fi
    done

    if [[ -n "$unsplit_flac" && ! "$unsplit_flac" =~ ^[0-9] ]]; then
        echo "$cue_file + $unsplit_flac"
        echo --- Cleaning cue ---
        grep -E "^\s*(FILE|TRACK|INDEX|TITLE|PERFORMER)" "$unclean_cue.cue" | sed -E 's/:7[5-9]/:74/g' > clean_cue.cue

        echo "--- Split tracks ---"
        if shnsplit -f clean_cue.cue -o flac -t "${loop_split}-%n" "$unsplit_flac"; then
            echo "--- Add tag from clean cue to split tracks ---"
            cuetag.sh clean_cue.cue "${loop_split}"-[0-9]*.flac           
        else
            echo "ERROR: shnsplit dont works with $unsplit_flac"
        fi

        echo ---delete clean cue file ---
        rm clean_cue.cue
        
    else
        echo "Error: $cue_file dint has a pair"
    fi
done

echo --- open picard for edit tags ---
picard [0-9]*.flac -e CLUSTER -e LOOKUP all
echo --- close picard ---

echo --- rename current folder to album name ----

safe_folder_name=$(printf "%s" "$album_name" | tr -d '\r\n' | sed -E 's/[\\/:\*\?"<>|]/_/g')
safe_folder_name=$(printf "%s" "$safe_folder_name" | sed -E 's/^[[:space:]]+//; s/[[:space:]]+$//')
safe_folder_name=$(printf "%s" "$safe_folder_name" | sed -E 's/\.+$//')

mv "$PWD" "${PWD%/*}/$safe_folder_name"

echo --- finish ----