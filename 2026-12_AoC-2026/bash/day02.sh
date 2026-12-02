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

append_letter_to_string() {
    local letter="$1"
    local num="${counts[$letter]}"
    local temp="$(printf "%*s\n" $num)"

    temp="${temp// /$letter}"
    new_prog+="$temp"
}

part_two() {
    # set vars for `pattern`
    local pattern="roygbv"
    local len_patt="${#pattern}"
    local counter_patt=0
    local letter_patt="${pattern:$counter_patt:1}"
    local total=0

    # set vars for `program`
    declare -A counts
    read program < "$INPUT_FILE"

    for ((i=0; i < ${#program}; i++)); do
        local letter_prog="${program:i:1}"

        if ! [[ ${counts[$letter_prog]} ]]; then
            counts[$letter_prog]=1
        else
            counts[$letter_prog]="$((counts[$letter_prog] + 1))"
        fi
    done

    # create new "program", in order of "rvbgyo"
    local new_prog=""
    append_letter_to_string "r"
    append_letter_to_string "v"
    append_letter_to_string "b"
    append_letter_to_string "g"
    append_letter_to_string "y"
    append_letter_to_string "o"

    local counter_prog=0

    for ((i=0; i < ${#new_prog}; i++)); do
        local letter_prog="${new_prog:i:1}"

        counter_patt="$((counter_patt + 1))"
        letter_patt="${pattern:$((counter_patt % 6)):1}"

        while ! [[ $letter_prog == $letter_patt ]]; do
            counter_patt="$((counter_patt + 1))"
            letter_patt="${pattern:$((counter_patt % 6)):1}"
        done

        counter_prog="$((counter_prog + 1))"
    done

    echo "2026 D02 P2 = $counter_patt"
}

main() {
    # PART ONE
    part_one

    # PART TWO
    part_two
}

main
