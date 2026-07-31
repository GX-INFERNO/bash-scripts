greet() {
	local name=$1
	echo "welcome to skanda's linux," $name
}
age() {
	local age=$1
	echo "so u r "$age
	echo $3
}
greet "$1"

age "$2""$3"

