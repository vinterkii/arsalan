#!/bin/bash
# a Script made to install tookie osint

# Check available package managers
PACKAGE_MANAGER="source"

if [[ $(which apt) ]] ; then
    PACKAGE_MANAGER="apt"
elif [[ $(which dnf) ]] ; then
    PACKAGE_MANAGER="dnf"
elif [[ $(which pacman) ]] ; then
    PACKAGE_MANAGER="pacman"
elif [[ $(which apk) ]] ; then
    PACKAGE_MANAGER="apk"
else
    exit
fi

install() {
    # case the PACKAGE_MANAGER and install
    case "$PACKAGE_MANAGER" in
        "apt") sudo apt install aircrack-ng -y ;;
        "dnf") sudo dnf install aircrack-ng -y ;;
        "pacman") sudo pacman -Sy aircrack-ng ;;
        "apk") 
            apk add build-base git cmake autoconf automake libtool pkgconf linux-headers openssl-dev libpcap-dev zlib-dev
            rm -rf aircrack-ng
            git clone --depth 1 https://github.com/aircrack-ng/aircrack-ng.git
            cd aircrack-ng
            sh ./autogen.sh
            ./configure
            make CC=clang
            make CC=clang install
            cd ..
            rm -rf aircrack-ng ;;
        *) exit ;;
    esac
}

if [[ $(which aircrack-ng) ]]; then
    echo -e "installation done"
    exit
fi

while [[$RETRY_LIMIT -gt $TRY && ! $(which aircrack-ng) ]]; do
    install
done

echo -e "installation failed"
echo -e "$GREEN Installation complete"