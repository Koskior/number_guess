#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

# Check if user exists
USER=$($PSQL "SELECT user_id, games_played, best_game FROM users WHERE username='$USERNAME'")
if [[ -z $USER ]]
then
  # New user
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  # Insert user
  $PSQL "INSERT INTO users(username, games_played, best_game) VALUES('$USERNAME',0,0)" > /dev/null
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
  GAMES_PLAYED=0
  BEST_GAME=0
else
  # Existing user
  USER_ID=$(echo $USER | cut -d '|' -f1)
  GAMES_PLAYED=$(echo $USER | cut -d '|' -f2)
  BEST_GAME=$(echo $USER | cut -d '|' -f3)
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Generate secret number
SECRET=$(( RANDOM % 1000 + 1 ))
GUESS_COUNT=0

echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESS
  ((GUESS_COUNT++))

  # Check if input is an integer
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  if (( GUESS < SECRET ))
  then
    echo "It's higher than that, guess again:"
  elif (( GUESS > SECRET ))
  then
    echo "It's lower than that, guess again:"
  else
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET. Nice job!"
    break
  fi
done

# Update user stats
# Increment games played
$PSQL "UPDATE users SET games_played = games_played + 1 WHERE user_id=$USER_ID" > /dev/null

# Update best game if new record
CURRENT_BEST=$($PSQL "SELECT best_game FROM users WHERE user_id=$USER_ID" | xargs)
if [[ $CURRENT_BEST -eq 0 ]] || [[ $GUESS_COUNT -lt $CURRENT_BEST ]]
then
  $PSQL "UPDATE users SET best_game = $GUESS_COUNT WHERE user_id=$USER_ID" > /dev/null
fi
