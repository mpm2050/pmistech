#!/bin/bash

# Convert current date to YYYYMMDD format
current_date=$(date "+%Y-%m-%d %H:%M:%S")
year=$(echo "$current_date" | cut -d'-' -f1)
month=$(echo "$current_date" | cut -d'-' -f2)
day=$(echo "$current_date" | cut -d'-' -f3 | cut -d' ' -f1)
hour=$(echo "$current_date" | cut -d' ' -f2 | cut -d':' -f1)
minute=$(echo "$current_date" | cut -d':' -f2)
second=$(echo "$current_date" | cut -d':' -f3)

# Final output
echo "$year-$month-$day $hour:$minute:$second"

filename="${year}${month}${day}.md"
echo "Filename: $filename"

# Specify the folder where you want to create the file
folder="content/posts"

# Prompt the user for a folder number
echo "Select a folder number:"
echo "1. taaa"
echo "2. state_songs"
echo "3. sanadhanadharmam"
echo "4. think-big - Uyarvullal"
echo "5. work-culture - வேலைக்கலாச்சாரம்"
read -p "Enter folder number: " PostFolderNamenum

# Set the folder path based on user input
case "$PostFolderNamenum" in
    1) PostFolderName="taaa" ;;
    2) PostFolderName="state_songs" ;;
    3) PostFolderName="sanadhanadharmam" ;;
    4) PostFolderName="think-big" ;;
    5) PostFolderName="work-culture" ;;
    *) echo "Invalid selection"; exit 1 ;;
esac

folder="${folder}/${PostFolderName}"

# Check if the folder exists, create it if it doesn't
if [ ! -d "$folder" ]; then
    mkdir -p "$folder"
fi

# Count the number of files in the folder
filecount=$(find "$folder" -maxdepth 1 -type f | wc -l)
filecount=$((filecount + 1))

# Ensure filecount is always 4 digits with leading zeros
filecount=$(printf "%04d" "$filecount")

# Display the number of files
echo "Number of files in $folder: $filecount"

filename="${PostFolderName}-${filecount}-${year}${month}${day}.md"

# Check if the file exists, create it if it doesn't
if [ ! -f "$folder/$filename" ]; then
    # Define the source file, target file, and the temporary file
    sourceFile="archetypes/${PostFolderName}.md"
    tempFile="$folder/tempFile.md"
    targetFile="$folder/$filename"
    searchText="YYY-mm-dd hh:mm:ss"
    
    # Get the current date and time in the format YYYY-MM-DD hh:mm:ss
    currentDateTime="$year-$month-$day $hour:$minute:$second"
    
    # Replace text in the source file and save it to a temporary file
    sed -e "s/$searchText/$currentDateTime/g" -e "s/XXXPostCountXXX/$filecount/g" "$sourceFile" > "$tempFile"
    
    # Copy the temporary file to the target directory with the desired filename
    cp "$tempFile" "$targetFile"
    
    echo "Copied and renamed file to: $targetFile"
    echo "Created file: $targetFile"
    
    # Clean up temporary file
    rm -f "$tempFile"
else
    echo "File already exists: $folder/$filename"
fi
