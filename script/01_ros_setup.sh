#!/bin/bash

echo "PRESS [ENTER] TO CONTINUE THE INSTALLATION"
echo "IF YOU WANT TO CANCEL, PRESS [CTRL] + [C]"
read

echo "[Update the package lists]"
sudo apt update -y

echo "[Install curl gnupg lsb-release]"
sudo apt install -y curl gnupg lsb-release

echo "[Download the ROS keys]"
sudo curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key -o /usr/share/keyrings/ros-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(source /etc/os-release && echo $UBUNTU_CODENAME) main" | sudo tee /etc/apt/sources.list.d/ros2.list > /dev/null

echo "[Update the package lists]"
sudo apt update -y

echo "[Install ros-desktop version of Humble"
sudo apt -y install ros-humble-desktop

echo "[Environment setup and getting rosinstall]"
source /opt/ros/humble/setup.bash
echo "source /opt/ros/humble/setup.bash" >> $HOME/.bashrc

source $HOME/.bashrc
sudo apt install python3-colcon-common-extensions -y

echo "[Install RQT & Gazebo]"
sudo apt -y install ros-humble-rqt-*
sudo apt -y install gazebo
sudo apt -y install ros-humble-gazebo-*

source $HOME/.bashrc

echo "[Complete!!!]"
exit 0