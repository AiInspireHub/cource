#!/usr/bin/env bash

# Simple Interest Calculator
# Formula: Simple Interest = (Principal * Rate * Time) / 100

set -euo pipefail

read_number() {
    local prompt="$1"
    local value

    while true; do
        read -r -p "$prompt" value
        if [[ "$value" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
            printf '%s' "$value"
            return 0
        fi
        echo "Please enter a valid non-negative number." >&2
    done
}

echo "===== Simple Interest Calculator ====="

principal=$(read_number "Enter principal amount: ")
rate=$(read_number "Enter annual rate of interest (%): ")
time=$(read_number "Enter time period (years): ")

# Use awk for decimal arithmetic.
results=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN {
    interest = (p * r * t) / 100
    total = p + interest
    printf "%.2f %.2f\n", interest, total
}')

read -r simple_interest total_amount <<< "$results"

echo
echo "----- Calculation Result -----"
printf 'Principal:        %s\n' "$principal"
printf 'Annual rate:      %s%%\n' "$rate"
printf 'Time period:      %s years\n' "$time"
printf 'Simple interest:  %s\n' "$simple_interest"
printf 'Total amount:     %s\n' "$total_amount"
