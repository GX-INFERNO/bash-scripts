echo "apple" > fruit.txt
echo "banana" >> fruit.txt
echo "orange" >> fruit.txt
while read line; do
	echo "fruits: $line"
done < fruit.txt
