todo="todo.txt"
touch $todo
echo "================================================================================================================"
echo "      TO DO LIST MANAGER"

echo "                          -BY: SKANDA RAO  AND DEEPSEEK"
echo "============================================================================================================"
echo ""
menu(){
	echo "1) VIEW TASKS"
	echo "2) ADD TASKS"
	echo "3) DELETE TASKS"
	echo "4) EXIT"
	echo ""
}
show() {
	if [[ ! -s $todo ]]; then
		echo " no task left"
	else
		echo "your tasks:"
		echo "......................."
		nl -w2 -s". " "$todo"
	fi
}
delete() {
	show
	if [[ -s "$todo" ]]; then
		read -p " enter the task number to be deleted:" num
		sed -i "${num}d" "$todo"
		echo "task deleted "
	fi
}
add(){
	read -p "add the task:" tsk
	echo "$tsk" >> "$todo"
	echo "task added"
}
while true; do
	menu
	read -p "enter the choise(1-4):" chs
	case $chs in
		1) show ;;
		2) add ;;
		3) delete ;;
		4) echo "thank you"; break ;;
		*) echo "invalid pls chose 1 to 4" ;;
	esac
done
	

	
