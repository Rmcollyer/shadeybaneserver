#!/bin/bash
LIB=build/bin/magicbane.jar

# Load configuration into environment
if [ -f "magicbane.conf" ]; then
    set -a
    . ./magicbane.conf
    set +a
fi

if [ -f "logs/login.pid" ]; then
    PID=$(cat logs/login.pid)
    if ps -p $PID > /dev/null; then
        echo "Exit - server is already running"
        exit 1
    fi
fi
echo $$ > logs/login.pid
exec java -server -cp "$LIB:lib/*" engine.server.login.LoginServer
