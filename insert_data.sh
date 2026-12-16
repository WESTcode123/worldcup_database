#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
#damn men i did this automatically with bash scripting, i inserted the data in the .csv file
#into two tables, getting unique teams and etc hippie
cat games.csv | while IFS="," read year round WINNER OPPONENT winner_goals opponent_goals
do
if [[ $WINNER != "winner" ]]
then
checkwinner=$($PSQL "SELECT TEAM_ID FROM TEAMS WHERE NAME='$WINNER'")
echo "already exists id; $checkwinner"
echo $($PSQL "SELECT name FROM TEAMS WHERE NAME='$WINNER'")
if [[ -z $checkwinner ]]
then 
insertwinner=$($PSQL "INSERT INTO TEAMS(NAME) VALUES('$WINNER')")
echo "inserted successfully $insertwinner"
fi
fi

if [[ $OPPONENT != "opponent" ]]
then
checkopponent=$($PSQL "SELECT TEAM_ID FROM TEAMS WHERE NAME='$OPPONENT'")
echo "alread exists id; $checkopponent"

if [[ -z $checkopponent ]]
then
insertopponenet=$($PSQL "INSERT INTO TEAMS(NAME) VALUES('$OPPONENT')")
echo "inserted successfully $insertopponenet"
fi
fi

done



cat games.csv | while IFS="," read year round WINNER OPPONENT winner_goals opponent_goals
do 
if [[ $WINNER != "winner" ]]
then
insertgamestat=$($PSQL "INSERT INTO GAMES(YEAR,ROUND, WINNER_ID, OPPONENT_ID, WINNER_GOALS, OPPONENT_GOALS) VALUES($year, '$round', (select team_id from teams where name='$WINNER'), (select team_id from teams where name='$OPPONENT'),$winner_goals, $opponent_goals)")
echo $insertgamestat
fi
done