#!/bin/bash
LIB=build/bin/magicbane.jar

# Load configuration into environment
if [ -f "magicbane.conf" ]; then
    set -a
    . ./magicbane.conf
    set +a
fi

if [ -f "logs/world.pid" ]; then
    PID=$(cat logs/world.pid)
    if ps -p $PID > /dev/null; then
        echo "Exit - server is already running"
        exit 1
    fi
fi
echo $$ > logs/world.pid
exec java -server -cp "$LIB:lib/*" engine.server.world.WorldServer "$1"
