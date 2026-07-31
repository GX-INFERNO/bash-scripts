echo "================================================================================================================================================"
echo "     THE HEALTH BOT"
echo "                               -BY: SKANDA RAO    AND DEEPSEEK"
echo "================================================================================================================================================"
echo ""
echo "welcome to health bot "
read -p "your good name?:" nm
read -p " your gender?:" gd
if [[ "$gd" = "m" ]]; then
	read -p "your age sir:" ag
elif [[ "$gd" = "f" ]]; then
	read -p "your age madam:" ag
else
	read -p "your age :" ag
fi
read -p "how are you feeling today?[good/bad/okay]" md
if (( $ag < 18 )); then
	if [[ "$md" == "good" ]]; then
		echo "excellent, u still have long life...enjoy ur life"
	elif [[ "$md" == "okay" ]]; then
		echo "hmmm...u must learn to enjoy....even if it is a small win"
	elif [[ "$md" == "bad" ]]; then
		echo "ohh...life can be difficult some times...u must move on"
	else
		echo "please answer in good/bad/okay"
	fi
elif (( $ag < 45 && $ag >= 18 )); then
ege=$2
age=$2
	 if [[ "$md" == "good" ]]; then
		echo "excellent, this is the phase that build ur life...dont waste it"
	elif [[ "$md" == "okay" ]]; then
		echo "hmmm....u need focus more on things that make u happy...focus on ur dreams"
	elif [[ "$md" == "bad" ]]; then
		echo "ohh...life can be difficult some times...u r energetic now...use it in right direction"
	else
		echo "please answer in good/bad/okay"
	fi
elif ((  $ag >= 45 )); then

	if [[ "$md" == "good" ]]; then
		echo "excellent, this is very delicate stage of life....keep smiling and keep away stress"
	elif [[ "$md" == "okay" ]]; then
	
	 	echo"hmmm...find out what is blocking u r smile....dont take too much tension now"
	elif [[ "$md" == "bad" ]]; then
		echo"ohh....get rid of those troublesome things from ur mind....if possible take rest more"
	else
		echo "please answer in good/bad/okay"
	fi
fi
	



	
