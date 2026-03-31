#!/bin/bash
# =============================================================
# Script 1: System Identity Report
# Author: Vershita Pandey | Roll: 24BAI10602
# Course: Open Source Software (CSE0002) | VIT Bhopal
# Description: Displays a welcome screen with system info
#              and identifies the OS license.
# =============================================================

# --- Student details ---
STUDENT_NAME="Vershita Pandey"
ROLL_NUMBER="24BAI10602"
SOFTWARE_CHOICE="Git"

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                            # Kernel version
DISTRO=$(lsb_release -d 2>/dev/null | cut -f2 || cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Distro name
USER_NAME=$(whoami)                           # Current logged-in user
HOME_DIR=$HOME                                # Home directory of current user
UPTIME=$(uptime -p)                           # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y %H:%M:%S') # Formatted date and time

# --- Display the report ---
echo "============================================================"
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT         "
echo "============================================================"
echo ""
echo "  Student  : $STUDENT_NAME ($ROLL_NUMBER)"
echo "  Software : $SOFTWARE_CHOICE (GPL v2)"
echo ""
echo "------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Logged in as : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date & Time  : $CURRENT_DATE"
echo ""
echo "------------------------------------------------------------"
echo "  LICENSE INFORMATION"
echo "------------------------------------------------------------"

# Use a case statement to print license info based on software choice
case $SOFTWARE_CHOICE in
    Git)
        echo "  Git is licensed under the GNU General Public License v2."
        echo "  This means you are free to use, study, modify, and"
        echo "  redistribute Git — but any distributed changes must"
        echo "  also be released under GPL v2 (copyleft)."
        ;;
    Python)
        echo "  Python is licensed under the PSF License."
        echo "  It is permissive — you can use it freely in commercial"
        echo "  and open-source projects alike."
        ;;
    VLC)
        echo "  VLC is licensed under LGPL v2.1+ / GPL v2+."
        echo "  It can be embedded in other software under LGPL terms."
        ;;
    *)
        echo "  License information not found for $SOFTWARE_CHOICE."
        ;;
esac

echo ""
echo "============================================================"
echo "  This Linux OS is covered by the GNU GPL — free software."
echo "  'Free as in freedom, not free as in free beer.' — Stallman"
echo "============================================================"
