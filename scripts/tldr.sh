#!/usr/bin/env bash
set -e

echo "[+] Updating apt repos."
sudo apt-get update -y

echo "[+] Installing rustup from apt repos."
sudo apt-get install rustup -y

echo "[+] Installing Rust stable toolkit."
rustup default stable

echo "[+] Installing tldr from crates.io."
cargo install tealdeer

echo "[+] Creating and updating tldr cache."
tldr --update

echo "[+] Installation complete!"
exit 1

