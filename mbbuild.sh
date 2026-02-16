#!/bin/bash -e

# MagicBox : © 2022 Magicbane Project (www.magicbane.com)
# File:      mbbuild.sh (OVERRIDE)
# Purpose:   Compiles WITHOUT pulling from git to preserve local changes.

cd build/Server
# git remote update -- DISABLED
# git pull -- DISABLED

echo "Skipping git pull to preserve local changes..."

cd ../..
ant -buildfile build/build.xml
