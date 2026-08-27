#!/bin/bash

LOGFILES="file.log"

logfunct(){
    echo "$(date '+%Y-%M-%D %H:%M:%S') - $1" >> "$LOGFILES"

}

file=$1
read -r  -p "whats the file name you want to delete" file

if [ -z "$file" ]; then
    echo " please supply the file name. File cannot be empty"
    logfunct "error: File was empty"
    #return 1
elif [ ! -f "$file" ]; then
    echo " supply the right file"
    logfunct " file supply is not the right one"
   # return 1

fi

if [ -f "$file" ]; then
    rm $file
    echo " file has been deleted."
    logfunct "file $file has been delete"

fi


#check sytem info
df -h
uptime
free -h
