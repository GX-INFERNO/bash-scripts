echo "welcome to dragon dungen"
echo "it is very difficult"
read -p "would u continue" dec
if [[ $dec = "y" ]]; then
	echo "well u r brave then lets see what u can achieve"
	read -p "what is 18 times 2 subtracted by 6" re
	if [[ $re -eq 30  ]]; then 
		echo "omg u r such a genious "
		echo "u pass the dragon dungeon"
		echo "u go to u r village and becomes the king"
	else 
		echo "u mongrel think u can take on the dungeon with such a brian?"
		echo "dreco go eat his body and throw of the brain"
		echo "the end"
	fi
elif [[ $dec = "n" ]]; then
	echo "hmm u r weak from inside too then "
	echo "get lost u weak ling "
	echo "never come here again "
	echo "u go to u r village and continue u r farming"
else
	echo " u bloody bastard "
	echo " u r such a weak ling"
	echo "dont even have the courage to say yes or no"
	echo " dreco throw him away to the village before he wets his pants"
	echo " u were thrown to the village and u get the title of the weak and get mocked by the villagers for the rest of ur life"
fi
