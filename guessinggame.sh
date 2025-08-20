#!/usr/bin/env bash

# Function to count files (non-recursive)
file_count() {
  ls -1 | wc -l
}

correct=$(file_count)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
read guess

while [[ "$guess" != "$correct" ]]
do
  if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number:"
  elif [[ "$guess" -lt "$correct" ]]; then
    echo "Too low. Try again:"
  else
    echo "Too high. Try again:"
  fi
  read guess
done

echo "🎉 Congratulations! You guessed it right. There are $correct files."

