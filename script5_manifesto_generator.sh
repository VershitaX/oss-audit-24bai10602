#!/bin/bash
# =============================================================
# Script 5: Open Source Manifesto Generator
# Author: Vershita Pandey | Roll: 24BAI10602
# Course: Open Source Software (CSE0002) | VIT Bhopal
# Description: Asks the user three questions interactively,
#              then generates a personalised OSS philosophy
#              statement and saves it to a .txt file.
#
# Alias concept (demonstrated via comment):
#   You could add this to ~/.bashrc for quick access:
#   alias manifesto='bash ~/script5_manifesto_generator.sh'
# =============================================================

# --- Get current date for the manifesto timestamp ---
DATE=$(date '+%d %B %Y')

# --- Output filename includes the current username ---
OUTPUT="manifesto_$(whoami).txt"

echo "============================================================"
echo "       OPEN SOURCE MANIFESTO GENERATOR                     "
echo "============================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open-source philosophy statement."
echo ""
echo "------------------------------------------------------------"

# --- Read user input interactively ---
# 'read -p' displays a prompt and stores the response in a variable

read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""

read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""

read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

# --- Validate that all inputs are non-empty ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "  [!] All three questions must be answered."
    echo "  Please re-run the script and fill in all responses."
    exit 1
fi

echo "------------------------------------------------------------"
echo "  Generating your manifesto..."
echo ""

# --- Compose the manifesto by concatenating strings and variables ---
# Using >> to append each line to the output file

# Clear any previous version of the file first
> "$OUTPUT"

# Write the manifesto header
echo "============================================================" >> "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Vershita Pandey | 24BAI10602 | $DATE" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the personalised paragraph using the user's three answers
echo "  Every day, I rely on $TOOL — a piece of software that" >> "$OUTPUT"
echo "  someone built, shared, and gave to the world without" >> "$OUTPUT"
echo "  asking for anything in return. That act is what open" >> "$OUTPUT"
echo "  source means to me: $FREEDOM." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Open source is not just about code. It is a belief that" >> "$OUTPUT"
echo "  knowledge grows when it is shared, not hoarded. When one" >> "$OUTPUT"
echo "  developer publishes their work, a thousand others build" >> "$OUTPUT"
echo "  further. That is how $TOOL came to exist — and that is" >> "$OUTPUT"
echo "  why I intend to one day build and share $BUILD freely," >> "$OUTPUT"
echo "  so that someone I will never meet can stand on my work" >> "$OUTPUT"
echo "  the way I have stood on the work of others." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  The four freedoms — to use, study, modify, and share —" >> "$OUTPUT"
echo "  are not technical permissions. They are a philosophy." >> "$OUTPUT"
echo "  They say: trust people with knowledge. Trust them to" >> "$OUTPUT"
echo "  improve it. That is the foundation of open source," >> "$OUTPUT"
echo "  and it is the kind of developer I want to become." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  — Vershita Pandey, $DATE" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"

# --- Confirm save and display the manifesto ---
echo "  [✔] Manifesto saved to: $OUTPUT"
echo ""
echo "------------------------------------------------------------"

# Display the saved file contents
cat "$OUTPUT"

echo ""
echo "  To view it again anytime, run: cat $OUTPUT"
echo "============================================================"
