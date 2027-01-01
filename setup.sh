#!/bin/bash
 

if [ -z  "$1" ]; then 
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N=$1

groupadd sales$N
groupadd hr$N 

for user in ali sara; do 
    useradd -m -s /bin/bash $user$N 
    usermod -aG sales$N $user$N 
done 


for user in omar zara; do 
    useradd -m -s /bin/bash $user$N 
    usermod -aG hr$N $user$N
done 


 for team in sales$N hr$N; do 
    mkdir -p /srv/$team
    chown root:$team /srv/$team
    chmod 2770 /srv/$team 
done 

mkdir -p /srv/backups
chown root:root /srv/backups 
chmod 700 /srv/backups
