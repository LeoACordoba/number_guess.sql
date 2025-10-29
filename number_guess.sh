#!/bin/bash

# PSQL variable for querying the database
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Generate a random secret number between 1 and 1000
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

# Initialize guess counter
NUMBER_OF_GUESSES=0

# --- Get Username ---
echo "Enter your username:"
read USERNAME

# Check database for existing user
USER_DATA=$($PSQL "SELECT user_id, games_played, best_game FROM users WHERE username='$USERNAME'")

if [[ -z $USER_DATA ]]
then
  # New user
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  # Insert new user into the database
  INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  
  # Fetch the newly created user_id for later update
  USER_DATA=$($PSQL "SELECT user_id, games_played, best_game FROM users WHERE username='$USERNAME'")
fi

# Parse user data (if user exists or was just created)
IFS="|" read USER_ID GAMES_PLAYED BEST_GAME <<< "$USER_DATA"

if [[ $GAMES_PLAYED -gt 0 ]]
then
  # Existing user with games played
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# --- Game Logic ---
echo "Guess the secret number between 1 and 1000:"

# Main guessing loop
GUESS_GAME() {
  read GUESS

  # 1. Check if the guess is an integer
  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    GUESS_GAME
    return
  fi

  # Increment guess counter
  NUMBER_OF_GUESSES=$(( NUMBER_OF_GUESSES + 1 ))

  # 2. Check if the guess is correct
  if [[ $GUESS -eq $SECRET_NUMBER ]]
  then
    # Guessed correctly - End game
    echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    
    # Update database statistics
    NEW_GAMES_PLAYED=$(( GAMES_PLAYED + 1 ))
    
    # Determine new best game score
    if [[ $BEST_GAME -eq 0 || $NUMBER_OF_GUESSES -lt $BEST_GAME ]]
    then
      NEW_BEST_GAME=$NUMBER_OF_GUESSES
    else
      NEW_BEST_GAME=$BEST_GAME
    fi
    
    # Update user's record
    UPDATE_RESULT=$($PSQL "UPDATE users SET games_played=$NEW_GAMES_PLAYED, best_game=$NEW_BEST_GAME WHERE user_id=$USER_ID")
    
    return

  # 3. Check if the guess is higher or lower
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
    GUESS_GAME
    return

  elif [[ $GUESS -lt $SECRET_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
    GUESS_GAME
    return
  fi
}

# Start the game
GUESS_GAME