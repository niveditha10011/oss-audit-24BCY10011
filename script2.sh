#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Niveditha V A | Reg No: 24BCY10011
# Course: Open Source Software

PACKAGE="firefox"

echo "======================================================"
echo "         FOSS Package Inspector"
echo "======================================================"
echo ""

if command -v rpm &>/dev/null; then
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo "  [$PACKAGE] is INSTALLED (RPM-based system detected)"
        echo ""
        echo "  Package Details:"
        echo "  ----------------"
        rpm -qi "$PACKAGE" | grep -E "^(Version|License|Summary|URL)" | \
            awk '{printf "  %-10s: %s\n", $1, substr($0, index($0,$2))}'
    else
        echo "  [$PACKAGE] is NOT installed on this system."
        echo "  To install on Fedora/RHEL: sudo dnf install $PACKAGE"
        echo "  To install on Debian/Ubuntu: sudo apt install $PACKAGE"
    fi
elif command -v dpkg &>/dev/null; then
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        echo "  [$PACKAGE] is INSTALLED (Debian-based system detected)"
        echo ""
        echo "  Package Details:"
        echo "  ----------------"
        dpkg -s "$PACKAGE" | grep -E "^(Version|Maintainer|Description)" | \
            awk '{printf "  %-12s: %s\n", $1, substr($0, index($0,$2))}'
    else
        echo "  [$PACKAGE] is NOT installed on this system."
        echo "  To install: sudo apt install $PACKAGE"
    fi
else
    echo "  Cannot determine package manager. Please check manually."
fi

echo ""
echo "------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "------------------------------------------------------"

case "$PACKAGE" in
    firefox)
        echo "  Firefox: A nonprofit's fight to keep the web open."
        echo "  Mozilla's mission is to ensure the internet is a"
        echo "  global public resource, open and accessible to all."
        ;;
    httpd|apache2)
        echo "  Apache: the web server that built the open internet."
        echo "  Powers roughly 30% of all websites worldwide."
        ;;
    mysql)
        echo "  MySQL: open source at the heart of millions of apps."
        echo "  Its dual GPL/commercial license is a fascinating study"
        echo "  in how open source and business can coexist."
        ;;
    vlc)
        echo "  VLC: built by students in Paris who just wanted to"
        echo "  stream video — now it plays virtually anything, free."
        ;;
    git)
        echo "  Git: Linus Torvalds built this when a proprietary"
        echo "  tool let the Linux community down. Freedom born from"
        echo "  frustration — the most important version control tool"
        echo "  in the world today."
        ;;
    python3|python)
        echo "  Python: shaped entirely by community consensus."
        echo "  The PSF license is one of the most permissive,"
        echo "  which is why Python is everywhere."
        ;;
    libreoffice)
        echo "  LibreOffice: born from a community fork of OpenOffice."
        echo "  A lesson in how open source communities can reclaim"
        echo "  a project when corporate control threatens its future."
        ;;
    *)
        echo "  $PACKAGE: an open-source tool contributing to the"
        echo "  ecosystem of freely available software."
        ;;
esac

echo "======================================================"
