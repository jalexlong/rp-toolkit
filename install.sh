#!/usr/bin/env bash
set -e

echo "\
 _ __ _ __       | |_ ___   ___ | | | _(_) |_ 
| '__| '_ \ _____| __/ _ \ / _ \| | |/ / | __|
| |  | |_) |_____| || (_) | (_) | |   <| | |_ 
|_|  | .__/       \__\___/ \___/|_|_|\_\_|\__|
     |_|"

PKG_FILE="packages.txt"

if [ ! -f "$PKG_FILE" ]; then
    echo "[!] ERROR: $PKG_FILE not found!"
    exit 1
fi

sudo apt-get update -y
echo "[*] Installing bulk packages from $PKG_FILE..."
xargs -a "$PKG_FILE" sudo DEBIAN_FRONTEND=noninteractive apt-get install -y

source scripts/tldr.sh

