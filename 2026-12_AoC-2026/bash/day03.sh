#!/usr/bin/env bash

INPUT_FILE="../inputs/d03.txt"

part_one() {
    local rows_total="${#arr[@]}"
    local cols_total="${#arr[0]}"
    local sum=0

    # Read through rows (vertically)
    for ((y=0; y < rows_total; y++)); do
        # Read through the cols (horizontally)
        for ((x=0; x < cols_total; x++)); do
            # if not a tree, move to next item
            if ! [[ "${arr[$y]:$x:1}" == "#" ]]; then
                continue
            fi

            # if 1st tree is found, look right for other trees
            for ((dx="$((x+1))"; dx < cols_total; dx++)); do
                local second="${arr[$y]:$dx:1}"

                # if not a tree, move to next item
                if ! [[ "$second" == "#" ]]; then
                    continue
                fi

                local delta="$((dx - x))"

                # if second is found, check for third
                if ! [[ "${arr["$((y + delta))"]:$x:1}" == "#" ]]; then
                    continue
                fi

                # if third is found, check for fourth
                if ! [[ "${arr["$((y + delta))"]:$dx:1}" == "#" ]]; then
                    continue
                fi

                sum="$((sum + 1))"
            done
        done
    done

    echo "2026 D03 P1 = $sum"
}

main() {
    readarray -t arr < "$INPUT_FILE"

    # PART ONE
    part_one
}

main
