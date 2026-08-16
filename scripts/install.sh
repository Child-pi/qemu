#!/bin/bash
set -e

sudo apt-get update
sudo apt-get install -y gcc-riscv64-unknown-elf qemu-user qemu-user-static make xxd python3 curl wget git python3-pip zip unzip python3-numpy python3-pil

echo "Installation complete."
