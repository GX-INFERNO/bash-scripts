echo "================================================================================================================================================"
echo "       password generator"
echo "                                      -BY: SKANDA RAO  AND DEEPSEEK"
echo "================================================================================================================================================"
echo ""
up="ABCDEFGHILKLMNOPQRSTUVXYZ"
low="abcdefghijklmnopqrstuvwxyz"
num="1234567890"
sym="@#$%^&*"
all=$up$low$num$sym
len=${#all}
pswd=""	
 read -p "no of charecters ?:" nm

for (( i=1;i<=nm; i++ )); do
	idx=$(( RANDOM % $len ))
	dgt="${all:idx:1}"
	pswd=${pswd}${dgt}
done
echo "your password: $pswd"
if (( $nm <=4 )); then
	echo " the password is too weak"
elif (( $nm <32 && $nm >4 )); then
	echo "the password is moderately strong"
else
	echo "the password is ultra strong"
fi
echo ""
read -p "do u want to save this password?:" chs
if [[ "$chs" == "y" ]]; then
	read -p "for which do u use this as pasword?:" act
	today=$(date +"%d/%m/%y")
	echo "$today : $act : $pswd " >> saved_passwords.txt
	echo "your password is saved to saved_passwords.txt "
else
	echo "hope u wont forget it then"
fi
echo "thank you"

