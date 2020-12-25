#/bin/bash
# Amurak CBomber: bomberman game console clone
sudo apt -y install git g++ libncurses5-dev build-essential
git clone https://github.com/Amunak/CBomber
make
sudo make install