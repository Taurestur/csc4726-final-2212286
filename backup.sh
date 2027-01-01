#!/bin/bash 

if [ -z "$1" ]; then 
    echo  "Usage: sudo ./backup.sh team"
    exit 1
fi

team=$1

if [ ! -d /srv/$team ]; then 
     echo "/srv/$team does not exist"
     exit 1
fi 

file=/srv/backups/${team}_$(date +%F).tar.gz
if tar -czf $file /srv/$team; then
   echo "backup savedd to $file"
else
   echo "backup failed"
   exit 1
fi
