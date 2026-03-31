#!/usr/bin/env bash
# Script 1: System Identity Report
# Author: Shreyash Neeraj (24BCE10061) | Course: Open Source Software (OSS NGMC)
#
# Concepts used:
# - Variables
# - Command substitution: $(...)
# - Basic output formatting with echo

set -u

# --- Variables (edit these two for your submission) ---
STUDENT_NAME="Shreyash Neeraj"
SOFTWARE_CHOICE="Apache HTTP Server (httpd)"

# --- System info (command substitution) ---
KERNEL="$(uname -r)"
USER_NAME="$(whoami)"
HOME_DIR="${HOME:-$(getent passwd "$USER_NAME" | cut -d: -f6)}"
UPTIME="$(uptime -p 2>/dev/null || true)"
NOW="$(date '+%A, %d %B %Y %H:%M:%S %Z')"

# Distro name (portable approach)
DISTRO="$(. /etc/os-release 2>/dev/null && echo "${PRETTY_NAME:-$NAME}" || echo "Unknown Linux")"

# License message (what you’re expected to mention clearly)
OS_LICENSE="Linux kernel is licensed under GPL-2.0-only (GPL v2)."

# --- Display ---
echo "=============================================="
echo " Open Source Audit — System Identity Report"
echo "=============================================="
echo "Student : $STUDENT_NAME"
echo "Software: $SOFTWARE_CHOICE"
echo "----------------------------------------------"
echo "Distro  : $DISTRO"
echo "Kernel  : $KERNEL"
echo "User    : $USER_NAME"
echo "Home    : $HOME_DIR"
echo "Uptime  : ${UPTIME:-Unavailable}"
echo "Now     : $NOW"
echo "----------------------------------------------"
echo "License : $OS_LICENSE"
echo "=============================================="
