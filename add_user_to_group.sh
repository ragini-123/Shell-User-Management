#!/bin/bash

read -p "Enter username: " username
read -p "Enter group name: " group

if id "$username" &>/dev/null; then
    if getent group "$group" > /dev/null; then
        sudo usermod -aG "$group" "$username"
        echo "User '$username' added to group '$group' successfully."
    else
        echo "Group '$group' does not exist."
    fi
else
    echo "User '$username' does not exist."
fi
