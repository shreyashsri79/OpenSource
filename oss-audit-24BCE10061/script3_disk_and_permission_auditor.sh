#!/usr/bin/env bash
# Script 3: Disk and Permission Auditor
# Author: Shreyash Neeraj (24BCE10061)
#
# What it does:
# - Loops through important directories
# - Prints directory permissions/owner/group and size
# - Also checks a likely config directory for your chosen software
#
# Concepts used:
# - for loop over an array
# - if checks
# - command substitution
# - awk and cut for field extraction

set -u

# --- Directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

# --- Your chosen software package (used to guess config directory) ---
PACKAGE="${1:-httpd}"

echo "=============================================="
echo " Directory Audit Report"
echo "=============================================="

for DIR in "${DIRS[@]}"; do
  if [ -d "$DIR" ]; then
    PERMS_OWNER_GROUP="$(ls -ld "$DIR" | awk '{print $1, $3, $4}')"
    SIZE="$(du -sh "$DIR" 2>/dev/null | cut -f1)"
    echo "$DIR => Permissions/Owner/Group: $PERMS_OWNER_GROUP | Size: ${SIZE:-N/A}"
  else
    echo "$DIR => does not exist on this system"
  fi
done

echo "----------------------------------------------"
echo " Software config directory check"
echo "----------------------------------------------"

# Map package -> likely config directory (edit if your software differs)
CONFIG_DIR=""
case "$PACKAGE" in
  httpd|apache2) CONFIG_DIR="/etc/httpd" ;;          # Fedora/RHEL default
  mysql|mysql-server|mariadb|mariadb-server) CONFIG_DIR="/etc/my.cnf.d" ;;
  firefox|firefox-esr) CONFIG_DIR="$HOME/.mozilla" ;;
  vlc) CONFIG_DIR="$HOME/.config/vlc" ;;
  git) CONFIG_DIR="$HOME/.config/git" ;;
  python|python3) CONFIG_DIR="/usr/lib/python3" ;;
  *) CONFIG_DIR="/etc" ;;
esac

echo "Package    : $PACKAGE"
echo "Config dir : $CONFIG_DIR"

if [ -d "$CONFIG_DIR" ]; then
  CONF_PERMS="$(ls -ld "$CONFIG_DIR" | awk '{print $1, $3, $4}')"
  echo "Exists     : Yes"
  echo "Perms      : $CONF_PERMS"
else
  echo "Exists     : No (directory not found)"
fi

echo "=============================================="
