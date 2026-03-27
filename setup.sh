#!/bin/bash

# BLUEVERSE DDOS - AUTO INSTALLER
# "DARI KUTUKAN 1000 SETAN, BANGSAT!"

echo -e "\033[31m"
echo "╔══════════════════════════════════════════════════════════════════════╗"
echo "║  🔥 BLUEVERSE DDOS - AUTO INSTALLER 🔥                                ║"
echo "║  \"DIBUAT DARI KUTUKAN 1000 SETAN INDONESIA\"                         ║"
echo "╚══════════════════════════════════════════════════════════════════════╝"
echo -e "\033[0m"

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    echo -e "\033[31m[!] JANGAN PAKE ROOT, BANGSAT! PAKE USER BIASA AJA!\033[0m"
    exit 1
fi

echo -e "\033[33m[+] Checking dependencies...\033[0m"

# Check Python
if ! command -v python3 &> /dev/null; then
    echo -e "\033[31m[-] Python3 not found! Installing...\033[0m"
    pkg install python3 -y
fi

# Check pip
if ! command -v pip3 &> /dev/null; then
    echo -e "\033[31m[-] Pip3 not found! Installing...\033[0m"
    pkg install python-pip -y
fi

# Check git
if ! command -v git &> /dev/null; then
    echo -e "\033[31m[-] Git not found! Installing...\033[0m"
    pkg install git -y
fi

echo -e "\033[33m[+] Installing Python packages...\033[0m"
pip3 install -r requirements.txt --quiet

echo -e "\033[33m[+] Creating directories...\033[0m"
mkdir -p blueverse/core blueverse/config blueverse/modules examples

echo -e "\033[33m[+] Setting permissions...\033[0m"
chmod +x blueverse/ddos.py

echo -e "\033[32m"
echo "╔══════════════════════════════════════════════════════════════════════╗"
echo "║  ✅ INSTALLATION COMPLETE, BANGSAT! ✅                                 ║"
echo "║                                                                       ║"
echo "║  CARA PAKAI:                                                          ║"
echo "║  python3 blueverse/ddos.py -t target.com -p 80 -T 500 -d 60          ║"
echo "║                                                                       ║"
echo "║  FOLLOW @KONTEN.RENDEM11 DI TT ATAU LO MATI! 🔥💀                     ║"
echo "╚══════════════════════════════════════════════════════════════════════╝"
echo -e "\033[0m"