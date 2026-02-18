#!/bin/bash -e

# MagicBox : © 2022 Magicbane Project (www.magicbane.com)
# File:      mbstart.sh
# Purpose:   Main entrypoint to spin up a cold game.

cat /dev/null > console_login
cat /dev/null > console_server

# Load in config data for MagicBane
if [ -f "mb.conf/magicbane.conf" ]; then
    CONFIGFILE="mb.conf/magicbane.conf"
else
    CONFIGFILE="mb.data/magicbane.conf"
fi

echo "Configure using $CONFIGFILE"

set -a
. "$CONFIGFILE"
set +a

# Build CLASSPATH from lib folder
CP=""
for jar in lib/*.jar; do
    CP="$CP:$jar"
done
export CLASSPATH="$CP"

if [ "$MB_BIND_ADDR" == "0.0.0.0" ]; then
    export MB_BIND_ADDR=$(hostname -I | awk '{print $1}')
fi

# Touch population file if it does not yet exist
if [ ! -f "mb.data/$MB_WORLD_NAME.pop" ]; then
    echo "mb.data/$MB_WORLD_NAME.pop"
    echo 0 > "mb.data/$MB_WORLD_NAME.pop"
fi

echo "starting servers"

./mblogin_start.sh &>> console_login &
./mbserver_start.sh "$1" &>> console_server &
exit 0
