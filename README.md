# Linux User Management System

A Bash script that provides an interactive menu-driven interface for managing Linux users, using core Linux user-administration commands.

## Features

- Add a new user
- Delete an existing user
- List all users
- Check if a specific user exists
- Change a user's password
- Lock a user account
- Unlock a user account
- Exit the program

## Requirements

- A Linux system (tested on Ubuntu)
- Root or sudo privileges (required for user management operations)

## Usage

```bash
chmod +x user_management.sh
sudo ./user_management.sh
```

Follow the on-screen menu to select the desired operation.

## Commands Used

This script relies on standard Linux user-administration commands, including:
- `useradd` — create a new user
- `userdel` — delete a user
- `passwd` — set or change a user's password
- `usermod -L` / `usermod -U` — lock and unlock a user account

## Author

Youssef Zakaria Fahmy
