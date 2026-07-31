echo "==========================================================================================================="
echo "           GUESS      THE      FRUIT   "
echo "                                               -BY : SKANDA RAO  AND DEEPSEEK"
echo "==========================================================================================================="  
items=('apple' 'mango' 'grapes' 'banana' 'orange' 'guava')
rn=$(( RANDOM % ${#items[@]} ))
sct=${items[$rn]}
echo ""
echo "fruits in my pocket:"
for f in "${items[@]}"; do
	echo " - $f"
done
echo ""
read -p "which fruit is in my mind?:" gs
echo ""
if [[ $sct = $gs ]]; then
	echo "eureka! u got it "
	echo " i think u r a mind reader"
else
	echo "nah nah i had $sct in my mind"
	echo "better luck next time"
fi
echo "thank you"


