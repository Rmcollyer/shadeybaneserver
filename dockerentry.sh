#!/bin/bash

# MagicBox : © 2022 Magicbane Project (www.magicbane.com)
# File:      dockerentry.sh (OVERRIDE)
# Purpose:   Entry point with FIXED database credentials.

# reset pid 1
exec $@

# Load config data
if test -f "mb.conf/magicbane.conf"; then
    CONFIGFILE="mb.conf/magicbane.conf"
   else
    CONFIGFILE="mb.data/magicbane.conf"
fi

echo Configure using $CONFIGFILE

set -a
. $CONFIGFILE
set +a

MBBUILD="master"
export CLASSPATH=/usr/share/java/*

echo $MB_DATABASE_ADDRESS

if [ $MB_DATABASE_ADDRESS == "localhost" ]; then

# Start mysql
sudo service mysql start

# FIX: Set password correctly for MySQL 8.0/5.7
echo "Setting up magicbox user with password..."
sudo mysql -u root -e "CREATE USER IF NOT EXISTS 'magicbox'@'localhost' IDENTIFIED BY 'ArtyomWasHere';"
sudo mysql -u root -e "GRANT ALL PRIVILEGES ON *.* TO 'magicbox'@'localhost';"
sudo mysql -u root -e "FLUSH PRIVILEGES;"
sudo mysql -u root -e "SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));"

echo "Looking for patchings..."
MBPDIR=( /home/mbbox/magicbane/mb.conf/*.mbp )
if [ -f ${MBPDIR[0]} ]; then
   MBBUILD=$( basename ${MBPDIR[0]} .mbp )
   echo "Processing patchings file: $MBBUILD"
   mysql < ${MBPDIR[0]}
else
   echo "No Patchings file found"
fi

fi

# extract heightmaps
tar xf mb.data/heightmaps.tar.gz -C mb.data/

# install nano
sudo apt-get -qq install nano

# build target
./mbbuild.sh $MBBUILD

# startup the game
./mbstart.sh &

echo "Magicbane is running!"

sleep infinity
