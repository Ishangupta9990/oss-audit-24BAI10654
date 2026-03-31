#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Ishan Gupta | Course: Open Source Software
# Description: Displays a welcome/identity screen for the
#              Linux system, including kernel info, user,
#              uptime, date/time, and license information.
# ============================================================

# --- Student/Project Variables ---
STUDENT_NAME="Ishan Gupta"          
REG_NUMBER="24BAI10654"   
SOFTWARE_CHOICE="Git"               # Chosen open-source software

# --- Gather System Information using command substitution ---
KERNEL=$(uname -r)                  # Kernel release version
DISTRO=$(cat /etc/os-release | grep "^PRETTY_NAME" | cut -d= -f2 | tr -d '"')
USER_NAME=$(whoami)                 # Currently logged-in user
HOME_DIR=$HOME                      # Home directory of current user
UPTIME=$(uptime -p)                 # Human-readable uptime
DATETIME=$(date '+%A, %d %B %Y | %H:%M:%S')  # Formatted date and time
HOSTNAME=$(hostname)                # System hostname

# --- Linux OS License ---
# The Linux kernel is licensed under GPL v2 (GNU General Public License version 2)
OS_LICENSE="GNU General Public License v2 (GPL-2.0)"

# --- Display Banner ---
echo "================================================================"
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT"
echo "================================================================"
echo ""

# --- Student Info ---
echo "  Student  : $STUDENT_NAME"
echo "  Reg. No  : $REG_NUMBER"
echo "  Software : $SOFTWARE_CHOICE"
echo ""
echo "----------------------------------------------------------------"

# --- System Info ---
echo "  Hostname         : $HOSTNAME"
echo "  Distribution     : $DISTRO"
echo "  Kernel Version   : $KERNEL"
echo "  Logged-in User   : $USER_NAME"
echo "  Home Directory   : $HOME_DIR"
echo "  System Uptime    : $UPTIME"
echo "  Current Date/Time: $DATETIME"
echo ""
echo "----------------------------------------------------------------"

# --- License Info ---
echo "  This system runs Linux, which is covered by:"
echo "  License: $OS_LICENSE"
echo ""
echo "  Under GPL-2.0, anyone may run, study, share, and"
echo "  modify this software — as long as they share their"
echo "  changes under the same license."
echo ""
echo "================================================================"
echo "  'Free software is a matter of liberty, not price.' — RMS"
echo "================================================================"
