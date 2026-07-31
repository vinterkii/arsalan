#!/bin/bash
# a Script made to install tookie osint

RED='\033[0;31m'
GREEN='\033[0;32m'

RESET='\033[0m\x1B[0m'

GIT_CHECK=$(which git)

RETRY=0
RETRY_LIMIT=3

if [[ $GIT_CHECK ]]; then
    sleep 0
else 
    echo -e "$RED git is not installed please install$RESET"
    exit
fi

git_clone() {
    git clone https://github.com/alfredredbird/tookie-osint.git

    if [[ ! -d ./tookie-osint && $RETRY_LIMIT -gt $RETRY ]]; then
        ((RETRY++))
        sleep 5
        git_clone
    elif [[ $RETRY -ge $RETRY_LIMIT ]]; then
        echo -e "$RED can't clone the git repo $RESET"
        return 
    else
        bash tookie-osint/install.sh
        rm -rf tookie-osint 
        echo -e "$GREEN Installation complete$RESET"
        return
    fi
}

git_clone