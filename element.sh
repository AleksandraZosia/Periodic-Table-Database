#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

GET_EL_INFO_BY_N(){
NUMBER=$1
NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number=$1")
SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number=$1")
TYPE_ID=$($PSQL "SELECT type_id FROM properties WHERE atomic_number=$1")
if [[ ! -z $TYPE_ID ]]
then
TYPE=$($PSQL "SELECT type FROM types WHERE type_id='$TYPE_ID'")
fi
MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number=$1")
BOILING=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number='$1'")
MELTING=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number='$1'")
}

GET_EL_INFO_BY_SYMBOL(){
SYMBOL=$1
NAME=$($PSQL "SELECT name FROM elements WHERE symbol='$1'")
NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol='$1'")
if [[ ! -z $NUMBER ]]
then
TYPE_ID=$($PSQL "SELECT type_id FROM properties WHERE atomic_number=$NUMBER")
TYPE=$($PSQL "SELECT type FROM types WHERE type_id='$TYPE_ID'")

MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number=$NUMBER")
BOILING=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number=$NUMBER")
MELTING=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number=$NUMBER")
fi
}

GET_EL_INFO_BY_NAME(){
NAME=$1
SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE name='$1'")
NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name='$1'")
if [[ ! -z $NUMBER ]]
then
TYPE_ID=$($PSQL "SELECT type_id FROM properties WHERE atomic_number=$NUMBER")
TYPE=$($PSQL "SELECT type FROM types WHERE type_id='$TYPE_ID'")
MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number=$NUMBER")
BOILING=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number=$NUMBER")
MELTING=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number=$NUMBER")
fi
}


if [[ -z $1 ]]
then
echo "Please provide an element as an argument."
else
if [[ ! $1 =~ ^[0-9]+$ && ${#1} -gt 2 ]]
then
GET_EL_INFO_BY_NAME $1
fi

if [[ ! $1 =~ ^[0-9]+$ && ${#1} -lt 3 ]]
then
GET_EL_INFO_BY_SYMBOL $1
fi

if [[ $1 =~ ^[0-9]+$ ]]
then 
GET_EL_INFO_BY_N $1
fi

if [[ -z $NAME || -z $TYPE ]]
then
echo "I could not find that element in the database."
else echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
fi
fi