#!/bin/bash

shopt -s nullglob

DIR="./"
CAT=false

# Parse the fastq directory name.
if [[ "$1" == "--fastq_dir" ]]; then
    shift 1
    DIR="$1/"
    shift 1
fi

# Check for optional --cat_lanes <lanes> - the lanes to concatenate.
if [[ "$1" == "--cat_lanes" ]]; then
    shift 1
    lanes=("$@")
fi

if [ "${#lanes[@]}" -gt 0 ] && [ -n "${lanes[0]}" ]; then
    CAT=true
fi

# Detect sample prefixes.
SAMPLES=$(find . -name "*.fastq.gz" | while read -r f; do basename "$f" | cut -c 1-3; done | sort | uniq)

# Concat or rename.
if [ "$CAT" = true ]; then
    echo "Concatenating lanes..."
    for i in $SAMPLES; do
        files_to_cat=()
        for lane in "${lanes[@]}"; do
            files_to_cat+=("$DIR"*"${i}"*_L00"${lane}"_R1_001.fastq.gz)
        done
        zcat "${files_to_cat[@]}" | gzip >"${i}_ME_L001_R1_001.fastq.gz"
    done
else
    echo "Parsing lanes (no concatenation)..."
    for i in $SAMPLES; do
        cat "$DIR"*"$i"*_L001_R1_001.fastq.gz >"$i"_ME1_L001_R1_001.fastq.gz
        cat "$DIR"*"$i"*_L002_R1_001.fastq.gz >"$i"_ME2_L001_R1_001.fastq.gz
        cat "$DIR"*"$i"*_L003_R1_001.fastq.gz >"$i"_ME3_L001_R1_001.fastq.gz
        cat "$DIR"*"$i"*_L004_R1_001.fastq.gz >"$i"_ME4_L001_R1_001.fastq.gz
    done
fi
