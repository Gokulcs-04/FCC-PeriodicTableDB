#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

#ARGUMENT VALIDATION
if [[ -z $1 ]]
then
  echo -e "Please provide an element as an argument."
  exit 0
else
  ARG=$1
fi

if [[ $ARG -ge 1 && $ARG -le 10 ]]
then
  ATOMIC_NUMBER=$ARG
else 
  if [[ $ARG =~ ^[a-z|A-Z]{1,2}$ ]]
  then
    ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol = '$ARG'")
  else
    if [[ $ARG =~ ^[a-zA-Z]*$ ]]
    then
      ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$ARG'")
    fi
  fi
fi

if [[ -z $ATOMIC_NUMBER ]]
then
  echo "I could not find that element in the database."
  exit 0
else
  #DATA RETRIEVAL
  ELEMENT_NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number = $ATOMIC_NUMBER")
  ELEMENT_SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $ATOMIC_NUMBER")
  ELEMENT_MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $ATOMIC_NUMBER")
  ELEMENT_MELTING_POINT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $ATOMIC_NUMBER")
  ELEMENT_BOILING_POINT=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $ATOMIC_NUMBER")
  ELEMENT_TYPE=$($PSQL "SELECT type FROM types INNER JOIN properties ON properties.type_id = types.type_id WHERE atomic_number = $ATOMIC_NUMBER")
fi
#EXPECTED OUTPUT
echo -e "The element with atomic number $ATOMIC_NUMBER is $ELEMENT_NAME ($ELEMENT_SYMBOL). It's a $ELEMENT_TYPE, with a mass of $ELEMENT_MASS amu. $ELEMENT_NAME has a melting point of $ELEMENT_MELTING_POINT celsius and a boiling point of $ELEMENT_BOILING_POINT celsius."
