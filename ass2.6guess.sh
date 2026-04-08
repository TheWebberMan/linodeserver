#!/bin/sh

number=$(( (RANDOM % 100) + 1))
guesses=0

echo "Guess a number between 1 and 100"

while true
do
    read -p "Your Guess: " guess
    guesses=$((guesses + 1))

    if [ "$guess" -lt "$number" ]; then
        echo "Too low"
    elif [ "$guess" -gt "$number" ]; then
        echo "Too high"
    else
        echo "🎉 Correct! You used $guesses guesses."
        break
    fi
done

