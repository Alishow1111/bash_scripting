#!/bin/bash

echo "Enter source directory:"
read directory

timestamp=$(date +"%Y-%m-%d_%H-%M")
backup="backup_$timestamp"
mkdir $backup
echo "Backup directory created: $backup"

echo "Copying .txt files from $directory"

count=0
for i in $(ls $directory)
do
    if [[ "$i" == *.txt ]]; then
        cp "$directory/$i" "$backup/$i"
        ((count++))
    fi
done

echo "Backup complete! Files backed up: $count"