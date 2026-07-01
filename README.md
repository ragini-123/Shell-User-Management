# Linux User Management and Backup Automation

## 📌 Project Overview

This project is a menu-driven Bash shell script developed for Linux system administration. It automates common administrative tasks such as user management, group management, password management, directory backup, and logging.

The project is designed to reduce manual effort and improve efficiency for Linux administrators.

---

## 🚀 Features

- Add New User
- Delete Existing User
- Change User Password
- Create Group
- Add User to Group
- Backup Directory using tar.gz
- List All System Users
- List All System Groups
- View Activity Logs
- Input Validation
- Root Permission Check
- Menu Driven Command Line Interface

---

## 🛠 Technologies Used

- Bash Shell Scripting
- Linux (Ubuntu)
- Git
- GitHub

---

## 📂 Project Structure

```
Shell-User-Management/
│── menu.sh
│── README.md
│── project.log
│── backup/
```

---

## ▶️ How to Run

Clone the repository

```bash
git clone <repository-link>
```

Go to project directory

```bash
cd Shell-User-Management
```

Give execute permission

```bash
chmod +x menu.sh
```

Run the script

```bash
sudo ./menu.sh
```

---

## 📋 Menu Options

1. Add User
2. Delete User
3. Change Password
4. Create Group
5. Add User to Group
6. Backup Directory
7. List Users
8. List Groups
9. View Logs
10. Exit

---

## 📦 Backup Feature

The script creates compressed backups using:

```
tar -czf
```

Backups are stored inside the **backup/** directory.

---

## 📝 Logging

Every important operation is stored inside:

```
project.log
```

Example:

```
2026-06-30 09:35:43 - User 'devops' created successfully.
2026-06-30 09:40:20 - Backup created successfully.
```

---

## 🔐 Security

- Requires sudo privileges
- Input validation implemented
- Checks user and group existence before operations

---

## 🎯 Learning Outcomes

- Linux User Administration
- Bash Shell Scripting
- Linux File Permissions
- Backup Automation
- Logging
- Git & GitHub
- System Administration Basics

## 👨‍💻 Author

Ragini Deshmukh


