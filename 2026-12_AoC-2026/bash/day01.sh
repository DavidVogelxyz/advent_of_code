#!/usr/bin/env bash

INPUT_FILE="../inputs/d01.txt"

part_one() {
    declare -A counts

    local factors=()
    local factor_count=3
    local total=1

    while read -r line; do
        if ! [[ "${counts[$line]}" ]]; then
            counts[$line]=1
        else
            counts[$line]="$((counts[$line] + 1))"
        fi
    done < "$INPUT_FILE"

    for ((i=0; i < "$factor_count"; i++)); do
        local tempval=0
        local tempkey=0

        for key in "${!counts[@]}"; do
            if (( ${counts[$key]} > tempval )); then
                tempval="${counts[$key]}"
                tempkey="$key"
            fi
        done

        factors+=($tempkey)
        unset counts[$tempkey]
    done

    for ((i=0; i < "${#factors[@]}"; i++)); do
        total="$((total * factors[i]))"
    done

    echo "2026 D01 P1 = $total"
}

part_two() {
    declare -A counts

    local factors=()
    local factor_count=3
    local total=1

    while read -r line; do
        if ! [[ "${counts[$line]}" ]]; then
            counts[$line]=1
        else
            counts[$line]="$((counts[$line] + 1))"
        fi
    done < "$INPUT_FILE"

    for ((i=0; i < "$factor_count"; i++)); do
        local tempval=100
        local tempkey=0

        for key in "${!counts[@]}"; do
            if (( ${counts[$key]} < tempval )); then
                tempval="${counts[$key]}"
                tempkey="$key"
            fi
        done

        factors+=($tempkey)
        unset counts[$tempkey]
    done

    for ((i=0; i < "${#factors[@]}"; i++)); do
        total="$((total * factors[i]))"
    done

    echo "2026 D01 P2 = $total"
}

main() {
    # PART ONE
    part_one

    # PART TWO
    part_two
}

main
