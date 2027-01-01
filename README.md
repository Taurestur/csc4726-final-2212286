# csc4726-final-2212286

 Mini Office Server

Name: Fardeel Ahmed
Rg.no: 2212286
Section: D
N: 286

## setup.sh

it creates the sales286 and hr286 groups, their four users, shared folder
for each team and a backup folder only the root can use.

to run: sudo ./setup.sh 286

## backup.sh

Makes a compressed dated backup of a team folder and saves it in /srv/backups.

to run: sudo ./backup.sh sales286 

## Cron jobs

30 2 * * * /home/fardeel/csc4726-final-2212286/backup.sh sales286
30 2 * * * /home/fardeel/csc4726-final-2212286/backup.sh hr286

Both backups run every day at 2:30 am

## On a  real office server
I would follow the 3-2-1 rule: 3 copies of the data, on 2 types of storage,
with 1 off-site and i would also delete old backups automatically and wil
test restoring them regularly..
