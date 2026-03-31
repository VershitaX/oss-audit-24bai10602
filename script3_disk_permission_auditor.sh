#!/bin/bash
# =============================================================
# Script 3: Disk and Permission Auditor
# Author: Vershita Pandey | Roll: 24BAI10602
# Course: Open Source Software (CSE0002) | VIT Bhopal
# Description: Loops through key system directories and
#              reports their size, owner, and permissions.
#              Also checks Git's config directory.
# =============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "============================================================"
echo "         DISK AND PERMISSION AUDITOR                        "
echo "============================================================"
echo ""
echo "  Auditing key Linux system directories..."
echo ""
printf "  %-20s %-12s %-30s\n" "DIRECTORY" "SIZE" "PERMISSIONS (type user group)"
echo "  --------------------------------------------------------------------"

# --- Loop through each directory using a for loop ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner user, and owner group using awk
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        # Get human-readable size; suppress permission errors with 2>/dev/null
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "  %-20s %-12s %-30s\n" "$DIR" "$SIZE" "$PERMS"
    else
        # Directory doesn't exist on this system (common in WSL)
        printf "  %-20s %-12s %-30s\n" "$DIR" "N/A" "[does not exist]"
    fi
done

echo ""
echo "------------------------------------------------------------"
echo "  GIT CONFIGURATION DIRECTORY AUDIT"
echo "------------------------------------------------------------"
echo ""

# --- Check Git's specific config directories ---
# Git stores global config in the user's home directory
GIT_DIRS=("$HOME/.gitconfig" "$HOME/.git" "/etc/gitconfig" "/usr/bin/git")

for ITEM in "${GIT_DIRS[@]}"; do
    if [ -e "$ITEM" ]; then
        # Item exists — print its permissions and owner
        PERMS=$(ls -ld "$ITEM" | awk '{print $1, $3, $4}')
        echo "  [✔] Found : $ITEM"
        echo "      Perms : $PERMS"
    else
        echo "  [–] Not found: $ITEM"
    fi
    echo ""
done

echo "------------------------------------------------------------"
echo "  WHY PERMISSIONS MATTER IN OPEN SOURCE"
echo "------------------------------------------------------------"
echo ""
echo "  In Linux, file permissions enforce the principle of least"
echo "  privilege. Git's config files (e.g. ~/.gitconfig) are"
echo "  readable only by the owner to protect credentials like"
echo "  usernames and tokens stored in plaintext."
echo ""
echo "  Open-source security depends on this transparency —"
echo "  anyone can audit what a program does, and the OS enforces"
echo "  who can change it."
echo ""
echo "============================================================"
