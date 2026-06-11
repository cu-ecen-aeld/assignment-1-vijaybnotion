#!/bin/bash

# Accepts the following arguments: the first argument is a full path to a file (including filename) on the filesystem, 
# referred to below as writefile; the second argument is a text string which will be written within this file, 
# referred to below as writestr

writefile=$1
writestr=$2

if [ $# -ne 2 ]
then 
    # Exits with return value 1 error and print statements if any of the parameters above were not specified
    echo "Incorrect number of arguments provided to the bash script"
    exit 1
fi

if [ ! -f $writefile ]
then 
    # Exits with return value 1 error and print statements if filesdir does not represent a directory on the filesystem
    dir=$(dirname "$1")
    if [ ! -d $dir ]
    then 
        # if directory doesn't exist, then create one.
        mkdir -p $dir
    fi
fi

echo $writestr > $writefile 