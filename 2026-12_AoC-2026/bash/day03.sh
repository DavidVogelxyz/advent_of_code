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

part_two() {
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

            # if 1st tree is found, look around
            for ((ny=$y; ny < rows_total; ny++)); do
                for ((nx=$x; nx < cols_total; nx++)); do
                    # skip the identical position
                    if (( nx == x )) && (( ny == y )); then
                        continue
                    fi

                    # if not a tree, move to next item
                    if ! [[ "${arr[$ny]:$nx:1}" == "#" ]]; then
                        continue
                    fi

                    local dx="$((nx - x))"
                    local dy="$((ny - y))"

                    # this check should prevent any duplication of non-rotated squares
                    if ((dx == 0)) && ((dy > 0)); then
                        continue
                    fi

                    # if second is found, check for third
                    if ! [[ "${arr["$((y + dx))"]:"$((x - dy))":1}" == "#" ]]; then
                        continue
                    fi

                    # check to make sure we're still in bounds
                    if (((x - dy) < 0)); then
                        continue
                    fi

                    # if third is found, check for fourth
                    if ! [[ "${arr["$((y + dx + dy))"]:"$((x - dy + dx))":1}" == "#" ]]; then
                        continue
                    fi

                    #echo "found box at: x = $x; y = $y; dx = $dx; dy = $dy"
                    sum="$((sum + 1))"
                done
            done
        done
    done

    echo "2026 D03 P2 = $sum"
}

main() {
    readarray -t arr < "$INPUT_FILE"

    # PART ONE
    part_one

    # PART TWO
    part_two
}

main
