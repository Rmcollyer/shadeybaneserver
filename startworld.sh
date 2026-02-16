#!/bin/bash
set -a
. mb.data/magicbane.conf
set +a
export CLASSPATH=/usr/share/java/*
export MB_BIND_ADDR=$(hostname -I | xargs)
./mbserver_start.sh >> console_server 2>&1 &
echo "World server starting, PID: $!"
