#!/bin/bash
set -e

echo "=========================================================="
echo " PREPARANDO AMBIENTE PARA JOHN THE RIPPER (BLEEDING JUMBO)"
echo "=========================================================="
sudo apt update
sudo apt install -y git build-essential libssl-dev zlib1g-dev yasm pkg-config libgmp-dev libpcap-dev libbz2-dev

cd ~
rm -rf ~/john
git clone https://github.com/openwall/john -b bleeding-jumbo

cd ~/john/src
./configure
make -s clean && make -sj$(nproc)

echo "=========================================================="
echo "¡AMBIENTE LISTO! Ya puedes ir a la carpeta 'hashes' y atacar."
echo "=========================================================="
