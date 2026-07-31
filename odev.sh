num=$1
div=$(( num % 2)) 
if [[ $div -eq 0 ]]; then 
	echo even 
else 
	echo odd
fi
