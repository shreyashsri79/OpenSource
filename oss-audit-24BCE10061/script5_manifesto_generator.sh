#!/usr/bin/env bash
# Script 5: Open Source Manifesto Generator
# Author: Shreyash Neeraj (24BCE10061)
#
# What it does:
# - Asks 3 questions interactively
# - Builds a short paragraph from the answers
# - Saves it to a text file named with your username
#
# Concepts used:
# - read for user input
# - string concatenation / variable interpolation
# - writing to a file with > and >>
# - date command
# - alias concept demonstrated via a comment (as required)

set -u

echo "=============================================="
echo " Open Source Manifesto Generator"
echo "=============================================="
echo "Answer three questions to generate your manifesto."
echo ""

read -r -p "1. Name one open-source tool you use every day: " TOOL
read -r -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -r -p "3. Name one thing you would build and share freely: " BUILD

DATE="$(date '+%d %B %Y')"
USER_NAME="$(whoami)"
OUTPUT="manifesto_${USER_NAME}.txt"

# Alias idea (demonstration only; not executed):
# alias run_manifesto='./script5_manifesto_generator.sh'

PARA="On ${DATE}, I reflect on how ${TOOL} shows the power of open collaboration. To me, freedom means '${FREEDOM}'—the ability to learn, modify, and share without asking permission. If I could contribute back, I would build '${BUILD}' and publish it openly so others can improve it, audit it, and adapt it to their needs."

# Write output (overwrite then append)
echo "Open Source Manifesto — ${USER_NAME}" > "$OUTPUT"
echo "Date: ${DATE}" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "$PARA" >> "$OUTPUT"

echo ""
echo "Manifesto saved to: $OUTPUT"
echo "----------------------------------------------"
cat "$OUTPUT"
