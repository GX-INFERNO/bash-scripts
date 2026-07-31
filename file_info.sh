for i in "$@"; do
	if [[ -e "$i" ]]; then
		if [[ -f "$i" ]]; then
			if [[ -x "$i" ]]; then
				echo " $i : executable file"
			else
				echo " $i : non-executable file"
			fi
		else
			echo " $i : directory"
		fi
	else
		echo " $i : does not exist"
	fi
done


