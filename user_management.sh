#!/bin/bash

read -p "Enter username: " username

echo "You entered: $username"

if id "$username" &>/dev/null; then
    echo "User '$username' already exists."
else
    sudo useradd -m "$username"

    if [ $? -eq 0 ]; then
        echo "User '$username' created successfully."
        sudo passwd "$username"
    else
        echo "Failed to create user."
    fi
fi
