#!/bin/bash
GREEN="\033[0;32m"
RED="\033[0;31m"
YELLOW="\033[1;33m"
NC="\033[0m"

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

LOG_FILE="project.log"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

echo -e "${GREEN}Color Test Successful${NC}"



view_logs() {
    cat "$LOG_FILE"
}

add_user() {
    read -p "Enter username: " username

    if [ -z "$username" ]; then
        echo "Username cannot be empty."
        return
    fi


    if id "$username" &>/dev/null; then
        echo "User '$username' already exists."
    else
        if sudo useradd -m "$username"; then
            sudo passwd "$username"
            echo "User '$username' created successfully."
            log_message "User '$username' created successfully."
        else
            echo "Failed to create user."
            log_message "Failed to create user '$username'."
        fi
    fi
}
delete_user() {
    read -p "Enter username to delete: " username

    if [ -z "$username" ]; then
        echo "Username cannot be empty."
        return
    fi

    if id "$username" &>/dev/null; then

        read -p "Are you sure you want to delete '$username'? (yes/no): " confirm

        if [ "$confirm" != "yes" ]; then
            echo "Operation cancelled."
            return
        fi

        if sudo userdel -r "$username"; then
            echo "User '$username' deleted successfully."
            log_message "User '$username' deleted successfully."
        else
            echo "Failed to delete user."
            log_message "Failed to delete user '$username'."
        fi

    else
        echo "User '$username' does not exist."
    fi
}

change_password() {
    read -p "Enter username: " username

    if [ -z "$username" ]; then
        echo "Username cannot be empty."
        return
    fi

    if id "$username" &>/dev/null; then
        sudo passwd "$username"
        echo "Password changed successfully."
        log_message "Password changed for '$username'."
    else
        echo "Failed to change password."
        log_message "Failed to change password for '$username'."
    fi
}

create_group() {
    read -p "Enter group name: " group

    if [ -z "$group" ]; then
        echo "Username cannot be empty."
        return
    fi


    if getent group "$group" > /dev/null; then
        echo "Group '$group' already exists."
        log_message "Group '$group' already exists."
    else
        if sudo groupadd "$group"; then
            echo "Group '$group' created successfully."
            log_message "Group '$group' created successfully."
        else
            echo "Failed to create group."
            log_message "Failed to create group '$group'."
        fi
    fi
}

add_user_to_group() {
    read -p "Enter username: " username
    read -p "Enter group name: " group

    if id "$username" &>/dev/null && getent group "$group" > /dev/null; then
        sudo usermod -aG "$group" "$username"
        echo "User added successfully."
        log_message "User '$username' added to group '$group'."
    else
        echo "failed to add user to group."
        log_message "Failed to add '$username' to '$group'."
    fi
}

backup_directory() {

    read -p "Enter directory path: " dir

    if [ -z "$dir" ]; then
        echo "Username cannot be empty."
        return
    fi


    if [ ! -d "$dir" ]; then
        echo "Directory does not exist."
        return
    fi

    mkdir -p backup

    DATE=$(date +%Y%m%d_%H%M%S)

    tar -czf backup/backup_$DATE.tar.gz "$dir"

    if [ $? -eq 0 ]; then
        echo "Backup completed successfully."
        log_message "Backup created for '$dir'."
    else
        echo "Backup failed."
        log_message "Backup failed for '$dir'."
    fi
}

list_users() {
    echo "===== System Users ====="
    cut -d: -f1 /etc/passwd
    log_message "Displayed all system users."
}

list_groups() {
    echo "===== System Groups ====="
    cut -d: -f1 /etc/group
    log_message "Displayed all system groups."
}


while true
do

echo "==============================="
echo " Linux User Management System"
echo "==============================="
echo "1. Add User"
echo "2. Delete User"
echo "3. Change Password"
echo "4. Create Group"
echo "5. Add User to Group"
echo "6. Backup Directory"
echo "7. List Users"
echo "8. List Groups"
echo "9. View Logs"
echo "10. Exit"

read -p "Enter your choice: " choice

case $choice in

1)
    add_user
    ;;

2)
    delete_user
    ;;

3)
    change_password
    ;;

4)
    create_group
    ;;

5)
    add_user_to_group
    ;;

6)
    backup_directory
    ;;

7)
    list_users
    ;;

8)
    list_groups
    ;;

9)
    view_logs
    ;;

10)
    echo "Thank You!"
    exit
    ;;

*)
    echo "Invalid Choice! Please enter a number between 1 and 10."
    ;;

esac

done
