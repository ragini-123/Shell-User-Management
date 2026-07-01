#!/bin/bash

read -p "Enter username: " username

if id "$username" &>/dev/null; then
    sudo passwd "$username"
    echo "Password changed successfully."
else
    echo "User '$username' does not exist."
fi
