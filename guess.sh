rn=$(( RANDOM % 100 + 1 ))
while true; do

	read -p "guess the number" gs
	if [[ $gs -gt $rn ]] ; then
		echo "ur guess is high"
	elif [[ $gs -lt $rn ]] ; then
		echo "ur guess is low"
	else
		echo "ta da u got it right. BINGO!"
		break
	fi
done
echo "thank you"

