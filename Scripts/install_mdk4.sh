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
        "apt") sudo apt install mdk4 -y ;;
        "dnf") 
            sudo dnf install -y pkg-config libnl-3-dev libnl-genl-3-dev libpcap-dev 
            rm -rf mdk4 
    	    git clone https://github.com/aircrack-ng/mdk4.git 
    	    cd mdk4
    	    make CC=clang
    	    sudo make CC=clang install  
            cd ..
            rm -rf mdk4 ;;
        "pacman") sudo pacman -Sy mdk4 ;;
        "apk") 
            sudo apk add pkg-config libnl-3-dev libnl-genl-3-dev libpcap-dev
            rm -rf mdk4 
    	    git clone https://github.com/aircrack-ng/mdk4.git
    	    cd mdk4
    	    make CC=clang
    	    sudo make CC=clang install
            cd ..
            rm -rf mdk4  ;;
        *) exit ;;
    esac
}

if [[ $(which aircrack-ng) ]]; then
    echo -e "installation done"
    exit
fi

while [[$RETRY_LIMIT -gt $TRY && ! $(sudo which mdk4) ]]; do
    install
done

echo -e "installation failed"
echo -e "$GREEN Installation complete"