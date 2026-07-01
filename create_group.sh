#!/bin/bash

read -p "Enter group name: " group

if getent group "$group" > /dev/null; then
    echo "Group '$group' already exists."
else
    sudo groupadd "$group"

    if [ $? -eq 0 ]; then
        echo "Group '$group' created successfully."
    else
        echo "Failed to create group."
    fi
fi
