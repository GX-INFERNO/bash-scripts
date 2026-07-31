echo "==========================================================================================================="
echo "  ROCK           PAPER           SCISSOR  "
echo "                                             -by: SKANDA .RAO AND DEEPSEEK"
echo "==========================================================================================================="
echo ""
echo "RULES:"
echo "1) rock"
echo "2) paper"
echo "3) scissor"
read -p "rock paper scisor ? which do u choose?:(choose 1,2,3)" rsp
case $rsp in
	1) p_name="rock" ;;
	2) p_name="paper" ;;
	3) p_name="scissor" ;;
	*) p_name="invalid"; exit 1;;
esac
comp=$(( RANDOM %3 + 1))
case $comp in
	1) c_name="rock" ;;
       	2) c_name="paper" ;;
	3) c_name="scissor";; 		       
	*) c_name="invalid"; exit 1;;
esac
echo ""
echo "u chose :" $p_name
echo "computer chose:" $c_name
echo "......"
if [[ $rsp -eq $comp ]]; then 
	echo "its a tie!"
elif [[ $rsp -eq 1 && $comp -eq 2 ]]; then
	echo "u lose! paper captures the rock"
elif [[ $rsp -eq 1 && $comp -eq 3 ]]; then
	echo "u win! rock destroys the scissor"
elif [[ $rsp -eq 2 && $comp -eq 1 ]]; then
	echo "u win! paper captures the rock"
elif [[ $rsp -eq 2 && $comp -eq 3 ]]; then
	echo "u lose! paper gets shredded by sciscor"
elif [[ $rsp -eq 3 && $comp -eq 1 ]]; then
	echo "u lose! rock destroys the scissor"
elif [[ $rsp -eq 3 && $comp -eq 2 ]]; then
	echo "u win! paper gets shredded by sciscor"
fi
echo "thank you for playing"



