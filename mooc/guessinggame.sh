#!/usr/bin/env bash
# File: guessinggame.sh

# Function to get the number of files in current directory
function file_count {
    echo $(ls -1 | wc -l)
}

correct_count=$(file_count)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Loop until user guesses correctly
while [[ $guess -ne $correct_count ]]
do
    read -p "Enter your guess: " guess
    if [[ $guess -lt $correct_count ]]
    then
        echo "Too low! Try again."
    elif [[ $guess -gt $correct_count ]]
    then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed right — there are $correct_count files."
    fi
done
