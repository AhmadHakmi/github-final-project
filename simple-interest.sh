#!/bin/bash
# Calculates simple interest from a principal, an annual rate of interest
# (in percent) and a time period in years.
#
# simple interest = principal * rate * time / 100

# Prompt until the user enters a non-negative number, then store it in $1.
read_number() {
  local value
  while true; do
    read -r -p "$2" value || { echo "No input received." >&2; exit 1; }
    if [[ $value =~ ^([0-9]+([.][0-9]+)?|[.][0-9]+)$ ]]; then
      printf -v "$1" '%s' "$value"
      return
    fi
    echo "Please enter a non-negative number." >&2
  done
}

read_number principal "Enter the principal amount: "
read_number rate "Enter the annual rate of interest (in %): "
read_number years "Enter the time period (in years): "

interest=$(awk -v p="$principal" -v r="$rate" -v t="$years" \
  'BEGIN { printf "%.2f", p * r * t / 100 }')

echo "The simple interest is: $interest"
