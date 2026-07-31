echo "welcome to election commision of india"
read -p "enter you name:" name
read -p "enter your age:" age
read -p "are you indian?:" n
if [[ $n == "y" ]]; then
	./vote.sh "$age"
else 
	echo "sorry u must be an indian to vote"
fi

