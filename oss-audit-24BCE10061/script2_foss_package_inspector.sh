#!/usr/bin/env bash
# Script 2: FOSS Package Inspector
# Author: Shreyash Neeraj (24BCE10061)
#
# What it does:
# - Checks whether a package is installed
# - Prints version/license/summary information (RPM or DPKG based)
# - Uses a case statement to print a 1-line philosophy note
#
# Concepts used:
# - if-then-else
# - case statement
# - pipes and grep

set -u

# --- Configure your chosen package here ---
# Fedora examples: httpd, mysql-server, firefox, vlc
# Debian examples: apache2, mysql-server, firefox-esr, vlc
PACKAGE="${1:-httpd}"

has_cmd() { command -v "$1" >/dev/null 2>&1; }

echo "=============================================="
echo " FOSS Package Inspector"
echo "=============================================="
echo "Package : $PACKAGE"
echo "----------------------------------------------"

if has_cmd rpm; then
  # --- RPM-based systems ---
  if rpm -q "$PACKAGE" &>/dev/null; then
    echo "Status  : INSTALLED (RPM)"
    # Show key fields (available on most RPMs)
    rpm -qi "$PACKAGE" | grep -E '^(Name|Version|Release|License|Summary|URL)\s*:' || true
  else
    echo "Status  : NOT INSTALLED (RPM)"
  fi
elif has_cmd dpkg-query; then
  # --- DPKG-based systems ---
  if dpkg-query -W -f='${Status}\n' "$PACKAGE" 2>/dev/null | grep -q "install ok installed"; then
    echo "Status  : INSTALLED (DPKG)"
    echo "Version : $(dpkg-query -W -f='${Version}\n' "$PACKAGE" 2>/dev/null)"
    # License isn't a single standard field in dpkg; show description and homepage
    apt-cache show "$PACKAGE" 2>/dev/null | grep -E '^(Description|Homepage)\s*:' | head -n 5 || true
  else
    echo "Status  : NOT INSTALLED (DPKG)"
  fi
else
  echo "Status  : Unknown (neither rpm nor dpkg-query found)"
fi

echo "----------------------------------------------"
echo "One-line philosophy note:"

# --- Case statement note (add/modify as you like) ---
case "$PACKAGE" in
  httpd|apache2)
    echo "Apache: a community-built web server that helped standardize the open web."
    ;;
  mysql|mysql-server|mariadb|mariadb-server)
    echo "MySQL/MariaDB: databases shaped by licensing choices and community forks."
    ;;
  firefox|firefox-esr)
    echo "Firefox: a nonprofit-led browser defending an open, standards-based internet."
    ;;
  vlc)
    echo "VLC: a practical example of open collaboration—built to play anything, anywhere."
    ;;
  git)
    echo "Git: open tooling born from a need to avoid proprietary lock-in."
    ;;
  python3|python)
    echo "Python: a language whose culture shows how communities steer technology."
    ;;
  *)
    echo "This package is FOSS when its source, license, and community keep it shareable."
    ;;
esac

echo "=============================================="
