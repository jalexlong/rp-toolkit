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
timeout_msg="[#] WARN: tldr update is taking too long. Skipping..."
timeout --kill-after 30s 10s tldr --update || echo $timeout_msg

echo "[+] Installation complete!"
exit 1

