#!/usr/bin/env bash

INPUT_FILE="../inputs/d03.txt"

part_one() {
    local rows_total="${#arr[@]}"
    local sum=0

    # Read through rows (vertically)
    for ((row=0; row < rows_total; row++)); do
        # Get the current line
        local pos_start=(${arr[$row]})

        # Total number of chars in row
        local cols_total="${#pos_start}"

        # Read through the cols (horizontally)
        for ((col=0; col < cols_total; col++)); do
            local char="${pos_start:$col:1}"

            # if not a tree, move to next item
            if ! [[ "$char" == "#" ]]; then
                continue
            fi

            # if 1st tree is found, look down for other trees
            for ((y="$((row + 1))"; y < $rows_total; y++)); do
                # if not a tree, move to next item
                if ! [[ "${arr[$y]:$col:1}" == "#" ]]; then
                    continue
                fi

                # if 2nd tree is found, go back to 1st tree and look right for 3rd tree
                for ((x="$((col + 1))"; x < $cols_total; x++)); do
                    # if not a tree, move to next item
                    if ! [[ "${pos_start:$x:1}" == "#" ]]; then
                        continue
                    fi

                    # if 3rd tree is found, check if "$x,$y" is tree; if not, move to next item
                    if ! [[ "${arr[$y]:$x:1}" == "#" ]]; then
                        continue
                    fi

                    # if all 4 trees are found, this is a rectangle
                    # only increment `sum` if a square
                    if ((($x - $col) == ($y - $row))); then
                        sum="$((sum + 1))"
                    fi
                done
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
