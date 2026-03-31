#!/bin/bash
# =============================================================
# Script 2: FOSS Package Inspector
# Author: Vershita Pandey | Roll: 24BAI10602
# Course: Open Source Software (CSE0002) | VIT Bhopal
# Description: Checks if a FOSS package is installed, shows
#              its version, and prints a philosophy note.
# =============================================================

# --- Set the package to inspect ---
PACKAGE="git"

echo "============================================================"
echo "         FOSS PACKAGE INSPECTOR — $PACKAGE                 "
echo "============================================================"
echo ""

# --- Check if the package is installed using if-then-else ---
# 'command -v' works on both Debian/Ubuntu (dpkg) and RHEL (rpm)
if command -v "$PACKAGE" &>/dev/null; then
    echo "  [✔] $PACKAGE is INSTALLED on this system."
    echo ""

    # --- Get version information ---
    VERSION=$("$PACKAGE" --version 2>/dev/null | head -1)
    echo "  Version  : $VERSION"

    # --- Try to get package metadata depending on distro ---
    if command -v dpkg &>/dev/null; then
        # Debian/Ubuntu-based (WSL Ubuntu uses this)
        echo ""
        echo "  Package details (dpkg):"
        dpkg -l "$PACKAGE" 2>/dev/null | grep "$PACKAGE" | awk '{print "  Status:", $1, "| Version:", $3}'
    elif command -v rpm &>/dev/null; then
        # RHEL/CentOS/Fedora-based
        echo ""
        echo "  Package details (rpm):"
        rpm -qi "$PACKAGE" 2>/dev/null | grep -E 'Version|License|Summary' | sed 's/^/  /'
    fi

else
    echo "  [✘] $PACKAGE is NOT installed on this system."
    echo ""
    echo "  To install Git on Ubuntu/Debian, run:"
    echo "    sudo apt update && sudo apt install git -y"
    echo ""
    echo "  To install Git on RHEL/Fedora, run:"
    echo "    sudo dnf install git -y"
fi

echo ""
echo "------------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTES"
echo "------------------------------------------------------------"

# --- Case statement: print a philosophy note for each package ---
case $PACKAGE in
    git)
        echo "  Git: Linus Torvalds built Git in 2005 in just 10 days"
        echo "  after BitKeeper — a proprietary VCS — withdrew free"
        echo "  access. Git embodies OSS values: transparent history,"
        echo "  distributed trust, and no single point of control."
        ;;
    apache2 | httpd)
        echo "  Apache: The web server that built the open internet."
        echo "  Born from patches to NCSA httpd — its name reflects"
        echo "  the community spirit: 'a patchy server'."
        ;;
    python3 | python)
        echo "  Python: Shaped entirely by community — Guido van Rossum"
        echo "  stepped down as BDFL in 2018, handing governance to"
        echo "  the elected Python Steering Council."
        ;;
    mysql)
        echo "  MySQL: Open source at the heart of millions of apps."
        echo "  Its dual-license (GPL + commercial) is a fascinating"
        echo "  study in how OSS can coexist with business models."
        ;;
    vlc)
        echo "  VLC: Built by students at École Centrale Paris who"
        echo "  needed a free tool to stream video. Now it plays"
        echo "  virtually every format ever invented."
        ;;
    firefox)
        echo "  Firefox: A nonprofit's fight for an open web against"
        echo "  browser monopolies. Mozilla's mission is to keep the"
        echo "  internet a public resource, not a corporate product."
        ;;
    *)
        echo "  $PACKAGE: An open-source tool contributing to the"
        echo "  ecosystem of freely shared software."
        ;;
esac

echo ""
echo "============================================================"
