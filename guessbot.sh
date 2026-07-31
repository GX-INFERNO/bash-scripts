echo "==========================================================================================================="
echo "       MIND  READER"
echo "                        -BY: SKANDA RAO AND  DEEPSEEK"
echo "==========================================================================================================="
echo "hi i am bashy"
echo " think of a number btw 1 and 100 in ur mind "
echo "i will try to guess it "
echo " i am not so expert so please help me by:"
echo "h= my guess is too high"
echo "l= my guess is too low"
echo "c= my guess is correct"
lw=1
hg=100
at=0
while true; do
	gs=$(( ( lw + hg ) / 2 ))
	at=$(( at + 1 ))
	echo "........."
	echo "attempt: $at  my guess: $gs "
	read -p " is it high{h} low {l} or correct {c}" ins
	case $ins in
		c)
		       	echo "eureka! i guessed it in $at attempts"
			break
			;;
		h) 
			hg=$(( gs - 1 ))
			echo " i will guess lower then"
			;;
		l)
			lw=$(( gs + 1 ))
			echo " i will guess higher then"
			;;
		*)
			echo "please enter c,h,l"
	esac
	if [[ $lw -gt $hg ]]; then
		echo "cheater cock"
		exit 1

	fi
done

