#!/bin/bash

sudo apt install -y python3-vcstool

vcs-import $HOME/inSectWRS2025 < $HOME/inSectWRS2025/inSect.repos

bash $HOME/inSectWRS2025/wrs_ws/src/choreonoid/misc/script/install-requisites-ubuntu-22.04.sh

bash $HOME/inSectWRS2025/script/10_ws_build.sh

echo "source $HOME/inSectWRS2025/wrs_ws/install/setup.bash" >> $HOME/.bashrc
source $HOME/.bashrc
