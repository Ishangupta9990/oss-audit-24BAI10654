#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Ishan Gupta | Course: Open Source Software
# Description: Checks if a chosen open-source package is
#              installed, prints its version and license,
#              and gives a philosophy note via case statement.
# ============================================================

# --- Package to inspect (our chosen software is Git) ---
PACKAGE="git"

echo "================================================="
echo "      FOSS Package Inspector"
echo "================================================="
echo ""

# --- Check if package is installed using if-then-else ---
# Try dpkg first (Debian/Ubuntu), then rpm (RHEL/Fedora/CentOS)
if command -v dpkg &>/dev/null; then
    # Debian/Ubuntu system: use dpkg -l to check
    if dpkg -l "$PACKAGE" &>/dev/null && dpkg -l "$PACKAGE" | grep -q "^ii"; then
        INSTALLED=true
        echo "  [FOUND] '$PACKAGE' is installed on this system."
        echo ""
        echo "  Package Details:"
        echo "  ----------------"
        # Extract version and description cleanly
        dpkg -l "$PACKAGE" | grep "^ii" | awk '{print "  Version : " $3}'
        dpkg -s "$PACKAGE" 2>/dev/null | grep -E "^(Maintainer|Homepage)" | \
            sed 's/^/  /'
    else
        INSTALLED=false
        echo "  [NOT FOUND] '$PACKAGE' is NOT installed."
        echo "  To install, run: sudo apt install $PACKAGE"
    fi

elif command -v rpm &>/dev/null; then
    # RPM-based system (RHEL, Fedora, CentOS)
    if rpm -q "$PACKAGE" &>/dev/null; then
        INSTALLED=true
        echo "  [FOUND] '$PACKAGE' is installed on this system."
        echo ""
        echo "  Package Details:"
        echo "  ----------------"
        rpm -qi "$PACKAGE" | grep -E 'Version|License|Summary|URL' | \
            sed 's/^/  /'
    else
        INSTALLED=false
        echo "  [NOT FOUND] '$PACKAGE' is NOT installed."
        echo "  To install, run: sudo dnf install $PACKAGE"
    fi
else
    echo "  Cannot determine package manager. Trying 'which' as fallback..."
    if which "$PACKAGE" &>/dev/null; then
        INSTALLED=true
        echo "  [FOUND] '$PACKAGE' binary exists at: $(which $PACKAGE)"
        # Show version using the tool itself
        "$PACKAGE" --version 2>/dev/null | head -1 | sed 's/^/  Version : /'
    else
        INSTALLED=false
        echo "  [NOT FOUND] '$PACKAGE' binary not in PATH."
    fi
fi

echo ""
echo "================================================="
echo "  Open Source Philosophy Note"
echo "================================================="

# --- Case statement: print philosophy note based on package name ---
case $PACKAGE in
    git)
        echo "  Git: Linus Torvalds built Git in 2005 after BitKeeper"
        echo "  revoked its free license. Rather than submit to a"
        echo "  proprietary tool, he wrote a better one in two weeks"
        echo "  and gave it to the world. Today, nearly every software"
        echo "  project on Earth depends on it."
        ;;
    httpd|apache2)
        echo "  Apache: the web server that helped build the open internet."
        echo "  It proved that community-built software could outperform"
        echo "  commercial alternatives at scale."
        ;;
    mysql|mariadb)
        echo "  MySQL/MariaDB: open source at the heart of millions of apps."
        echo "  MariaDB itself is a fork — born when Oracle acquired MySQL,"
        echo "  showing that the GPL protects communities from lock-in."
        ;;
    firefox)
        echo "  Firefox: a nonprofit browser defending the open web."
        echo "  When IE had 95% market share, Mozilla proved that a"
        echo "  community could build something better and freer."
        ;;
    vlc)
        echo "  VLC: built by students at Ecole Centrale Paris who needed"
        echo "  a tool that didn't exist. Now it plays virtually any media"
        echo "  format on any platform — freely."
        ;;
    python3|python)
        echo "  Python: shaped entirely by community since 1991."
        echo "  Guido van Rossum's 'benevolent dictator' model evolved"
        echo "  into a fully democratic PEP governance process."
        ;;
    libreoffice)
        echo "  LibreOffice: born from a fork of OpenOffice.org when Oracle"
        echo "  took over Sun. The community voted with their keyboards —"
        echo "  a perfect example of the GPL's protective power."
        ;;
    *)
        # Default case for any unrecognized package
        echo "  '$PACKAGE': Every open-source tool stands on a shared belief:"
        echo "  that knowledge grows faster when it is given away freely."
        ;;
esac

echo ""
echo "================================================="

# --- If installed, show git version directly as bonus ---
if [ "$INSTALLED" = true ] && [ "$PACKAGE" = "git" ]; then
    echo ""
    echo "  Git Version Check:"
    git --version | sed 's/^/  /'
    echo ""
    echo "  Git Configuration Locations:"
    echo "  System  : /etc/gitconfig"
    echo "  Global  : ~/.gitconfig"
    echo "  Local   : .git/config (per repository)"
fi
