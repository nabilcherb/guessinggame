#!/usr/bin/env bash

# Guess the number of regular files in the current directory.

count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

check_guess() {
    local guess="$1"

    if (( guess < target )); then
        echo "Your guess is too low. Try again."
        return 1
    elif (( guess > target )); then
        echo "Your guess is too high. Try again."
        return 1
    else
        echo "Congratulations! You guessed the correct number of files."
        return 0
    fi
}

target=$(count_files)
echo "How many files are in the current directory?"
while true; do
    read -r -p "Enter your guess: " guess
    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative integer."
    elif check_guess "$guess"; then
        break
    fi
done
