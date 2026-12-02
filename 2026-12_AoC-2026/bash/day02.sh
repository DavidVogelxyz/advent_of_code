#!/usr/bin/env bash

INPUT_FILE="../inputs/d02.txt"

part_one() {
    # set vars for `pattern`
    local pattern="roygbv"
    local len_patt="${#pattern}"
    local counter_patt=0
    local letter_patt="${pattern:$counter_patt:1}"

    # set vars for `program`
    read program < "$INPUT_FILE"
    local counter_prog=0

    for ((i=0; i < ${#program}; i++)); do
        local letter_prog="${program:i:1}"

        counter_patt="$((counter_patt + 1))"
        letter_patt="${pattern:$((counter_patt % 6)):1}"

        while ! [[ $letter_prog == $letter_patt ]]; do
            counter_patt="$((counter_patt + 1))"
            letter_patt="${pattern:$((counter_patt % 6)):1}"
        done

        counter_prog="$((counter_prog + 1))"
    done

    echo "2026 D02 P1 = $counter_patt"
}

main() {
    # PART ONE
    part_one
}

main
