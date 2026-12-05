#!/usr/bin/env bash

INPUT_FILE="../inputs/d04.txt"

chunk_and_compare() {
    local line="$1"
    local len_line="${#line}"

    # loop through sets of chunks, in order to find matches
    for ((i=0; i < "$len_line"; i++)); do
        local chunks=()
        local chars_processed="$((i + 1))"
        local num_chunks="$((len_line / chars_processed + 1))"

        # split `line` into "chunks"
        for ((j=0; j < "$num_chunks"; j++)); do
            local chunk="${line:(($j * $chars_processed)):$chars_processed}"
            chunks+=("$chunk")
        done

        # get the "standard" length of a chunk
        local len_chunk="${#chunks[0]}"

        # compare all characters of all "chunks"
        for ((j=0; j < "$len_chunk"; j++)); do
            # set `char_compare` as an empty string
            local char_compare=""

            # compare the "nth" letter of each "chunk"
            for ((k=0; k < "${#chunks[@]}"; k++)); do
                # get `char` from each chunk
                local char="${chunks[$k]:$j:1}"

                # if the character doesn't exist (incomplete chunk), no reason to compare
                ! [[ $char ]] && continue

                # if the character is "?", no reason to compare
                [[ "$char" == "?" ]] && continue

                # if `char_compare` is undefined, set equal to `char`
                ! [[ "$char_compare" ]] && char_compare="$char"

                # if NOT equal, go to next set of chunks (`len_chunk += 1`)
                # this will always pass for the 1st chunk, as it "compares against itself"
                # for other chunks, check will either pass, or skip to the next set of chunks
                ! [[ "$char" == "$char_compare" ]] && continue 3
            done
        done

        sum="$((sum + len_chunk))"

        break
    done
}

part_one() {
    local sum=0

    while read -r line; do
        chunk_and_compare "$line"
    done < "$INPUT_FILE"

    echo "2026 D04 P1 = $sum"
}

part_two() {
    local sum=0
    local single_line=""

    while read -r line; do
        single_line+="$line"
    done < "$INPUT_FILE"

    chunk_and_compare "$single_line"

    echo "2026 D04 P2 = $sum"
}

main() {
    # PART ONE
    part_one

    # PART TWO
    part_two
}

main
