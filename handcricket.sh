echo "============================================================================================================"
echo "      HAND CRICKET"
echo "                                                  -BY : SKANDA RAO"
echo "+============================================================================================================"
echo ""
echo " its a one over match "
read -p "heads(1) or tails(2)?:" toss
coin=$(( RANDOM % 2 +1 ))
if [[ $toss -eq $coin ]]; then
	echo " you win the toss"
	read -p "you chose batting(1) or bowling(2)?:" cts
	if [[ $cts -eq 1 ]]; then
		p1="player"
		p2="computer"
	elif [[ $cts -eq 2 ]]; then
		p2="player"
		p1="computer"
	else

		echo "invalid choice"
		echo "according to ICC the toss winner will bat first in case of an issue"
		p1="player"
		p2="computer"
	fi
else
	echo "comp won the toss"
	bb=$(( RANDOM % 2 +1 ))
	if [[ $bb -eq 1 ]]; then
		echo " comp chose to bat first"
		p2="player"
		p1="computer"
	else
		echo "comp chose to bowl first"
		p1="player"
		p2="computer"
	fi
fi

echo "========1st innings========="
echo " $p1 is  batting first"
echo "$p2 is bowling"
ps=0
cs=0
for i in {1..6}; do
	if [[ "$p1" == "player" ]]; then


		read -p "ball no:$i. choose a number btw 0 to 6 :" ts
		if (( $ts < 7 )); then
			cmp=$(( RANDOM % 7 ))
			if (( "$ts" == "$cmp" )); then
				echo "bowled ! what a ball ! batsman clean bowled"
				echo " well done $p2"
				break
			else
				ps=$(( $ps + $ts ))
				echo "the batsman swings his bat for $cmp runs"
				echo " $p1's total score: $ps"

			fi
		else
			echo "its a foul ball"
		 	f=$(( RANDOM % 6 + 1 ))
		 	echo " $p1 gets $f runs"
		 	cs=$(( $ps + $f ))
		 	echo "$p1's total score: $ps"
		fi
	else
		echo  "faah"
		 read -p "ball no:$i. choose a number btw 0 to 6 :" ts
		 if (( $ts < 7 )); then
			 cmp=$(( RANDOM % 7 ))
			 if (( "$ts" == "$cmp" )); then
				  echo "bowled ! what a ball ! batsman clean bowled"
				  echo " well done $p2"
				  break
			 else
				  ps=$(( $ps + $cmp ))
				  echo "the batsman swings his bat for $cmp runs"
				  echo " $p1's total score: $ps"
			fi
		else
			echo "its a foul ball"
			f=$(( RANDOM % 6 + 1 ))
			echo " $p1 gets $f runs"
			cs=$(( $ps + $f ))
		       	echo "$p1's total score: $ps"
		fi
	fi

done
echo "the first innings end. the target set by $p1 is : $ps"
tg=$(( $ps + 1 ))
echo "so now $p2 must chase down $tg to win"
echo "========2nd innings========"
for i in {1..6}; do
	if [[ "$p1" == "player" ]]; then


	 	read -p "ball no:$i. choose a number btw 0 to 6 :" ts
	 	if (( $ts < 7 )); then
			 cmp=$(( RANDOM % 7 ))
		 	if (( "$ts" == "$cmp" )); then
			 	 echo "bowled ! what a ball ! batsman clean bowled"
			  	echo " well done $p1"
			  	break


			else
				cs=$(( $cs + $cmp ))
				echo "the batsman swings his bat for $ts runs"
				echo " $p2's total score: $cs"

			fi
		else
			echo "its a foul ball"
			f=$(( RANDOM % 6 + 1 ))
			echo " $p2 gets $f runs"
			cs=$(( $cs + $f ))
			echo "$p2's total score: $cs"
		fi
		if [[ $cs -gt $ps ]]; then
			break
		fi

		
	else
		read -p "ball no:$i. choose a number btw 0 to 6 :" ts
		if (( $ts < 7 )); then
			 cmp=$(( RANDOM % 7 ))
			 if (( "$ts" == "$cmp" )); then
				  echo "bowled ! what a ball ! batsman clean bowled"
				  echo " well done $p1"
				   break
			else
				cs=$(( $cs + $ts ))
				echo "the batsman swings his bat for $ts runs"
				echo " $p2's total score: $cs"
			fi
		else
			 echo "its a foul ball"
			 f=$(( RANDOM % 6 + 1 ))
			 echo " $p2 gets $f runs"
			 cs=$(( $cs + $f ))
			 echo "$p2's total score: $cs"
		fi
		 if [[ $cs -gt $ps ]]; then
			  break
		fi
	fi

	
			
done
if [[ $cs -gt $ps ]]; then
	c=$(( $cs - $ps ))
	echo " $p2 wins by $c runs"
elif [[ $cs -lt $ps ]]; then
	p=$(( $ps - $cs ))
	echo "$p1 win by $p runs"
else
	echo " its a draw"
	echo "so we play a super bowl."
	read -p "heads(1) or tails(2)?:" toss
	coin=$(( RANDOM % 2 +1 ))
	if [[ $toss -eq $coin ]]; then 		       
	       	echo " you win the toss"
	        read -p "you chose batting(1) or bowling(2)?:" dec
		if [[ $dec -eq 1 ]]; then
			echo "player decides to bat. the computer bowls the super ball"
			b=$(( RANDOM % 7 ))
			read -p "choose a number btw 1 and 6:" t
			if (( $t < 7 ));then
				
				if (( $b == $t )); then
					echo "bowled amazing ball"
					st=0
				else
					echo " player hits the ball for $t runs"
					st=$t
				fi
			else
				echo "ohhh player left the ball....dot ball"
				st=0
			fi
			echo " 2nd innings"
			echo " computer needs to chase $(( $t+1)) "
			b2=$(( RANDOM % 7 ))
	                read -p "choose a number btw 1 and 6:" t2
			if (( $t < 7 ));then
				if (( $b2 == $t2 )); then
					echo " bowled... amazing ball"
					scr=0
				else
					echo " computer hits the ball for $b2 runs"
					scr=$b2
				fi
			else
				echo "ohh computer hits the ball for six"
				scr=6
			fi		
			if (( $st > $scr )); then
				echo "player wins"
			elif (( $st -eq $scr )); then
				echo "its a draw "
			else
				echo "computer wins"
			fi


		elif [[ $dec -eq 2 ]]; then
			echo "player decides to bowl first"
			b=$(( RANDOM % 7 ))
			read -p "choose a number btw 1 and 6:" t 
			if (( $t < 7 ));then
				if (( $b == $t )); then
					echo "bowled amazing ball"
					scr=0
				else
					echo " computer hits the ball for $b runs"
					scr=$b
				fi
			else
				echo "ohhh computer hits for a sixer"
				scr=6
			fi
			echo "2nd innings"
			echo "player needs to chase $(( $b + 1 )) runs"
			b2=$(( RANDOM % 7 ))
			read -p "enter number btw 0 and 6:" t2
			if (( $t2 < 7 )); then

				if (( $t2 == $b2 )); then
					echo "bowled amazing ball"
					st=0
				else
					echo " player hits the ball for $t2 runs"
					st=$t2
				fi
			else
				echo " player leaves the ball...dot ball"
				st=0
			fi
			if (( $st > $scr )); then
				echo "player wins"
			elif (( $st == $scr )); then
				echo " its a draw"
			else
				echo "computer wins"
			fi
		else
			echo "player has to bowl because of a foul"
			b=$(( RANDOM % 6 +1 ))
			read "choose a number btw 1 and 6:" -p t
			if (( $t < 7 ));then
				if (( $b == $t )); then
					echo "bowled amazing ball"
					sc=0
				else
					echo " computer hits the ball for $t runs"
					sc=$b
				fi
			else
				echo "ohhh computer hits for a sixer"
				sc=6
			fi
		echo " 2nd innings"
		 echo "player needs to chase $b+1 runs"
		b2=$(( RANDOM % 7 ))
		 read "enter number btw 0 and 6:" -p t2
		 if (( $t2 < 7 )); then
			 if (( $t2 == $b2 )); then
				 echo "bowled amazing ball"
				 st=0
			else
				echo " player hits the ball for $t2 runs"
				st=$t2
			fi

		else
			echo " player leaves the ball...dot ball"
			st=0
		fi
		if [[ $st > $scr ]]; then
			 echo "player wins"
		elif [[ $st -eq $scr ]]; then
			echo " its a draw"
		else
			echo "computer wins"
		fi

fi
