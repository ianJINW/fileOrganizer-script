source=$1
destination=$2

#echo $source
# Ensure source is a directory
if [[! -dd "$source" ]];then
	echo "Error: '$source' is not a directory"
	exit 1
fi

# Ensure the  destinations exist (If needed, create)
mkdir -p "$destination"/{Pictures,Documents,Videos,Music,Others}

#list source files
ls -la "$source"

#Loop over each file in the source directory
for file in "$source"/*; do
	echo $file

	#Skip if not a regular file
	if [[ ! -f $file ]]; then
		continue
	fi

	echo "This is a $file"
	case "$file" in 

		*.jpg|*.jpeg|*.png|*.gif)
			mv "$file" "$destination/Pictures"
                        echo "Moving $file to $destination/Pictures"
			;;

		*.pdf|*.doc|*.docx|*.txt)
			mv "$file" "$destination/Documents"
                        echo "Moving $file to $destination/Documents"
			;;

		*.mp4|*.mkv|*.avi)
			mv "$file" "$destination/Videos"
                        echo "Moving $file to $destination/Videos"
			;;

		*.mp3|*.wav)
			mv "$file" "$destination/Music"
			echo "Moving $file to $destination/Music"
			;;

		*)
			mv "$file" "$destination/Others"
			echo "Moved to Other"
			;;
	esac 

done
