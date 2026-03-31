#!/bin/bash
# =============================================================
# Script 4: Log File Analyzer
# Author: Vershita Pandey | Roll: 24BAI10602
# Course: Open Source Software (CSE0002) | VIT Bhopal
# Description: Reads a log file line by line, counts keyword
#              occurrences, and prints matching lines summary.
# Usage: ./script4_log_analyzer.sh [logfile] [keyword]
#   e.g: ./script4_log_analyzer.sh /var/log/syslog error
# =============================================================

# --- Accept log file path as first argument ($1) ---
# If no argument given, fall back to a common default log
LOGFILE=${1:-"/var/log/syslog"}

# --- Accept keyword as second argument ($2), default = "error" ---
KEYWORD=${2:-"error"}

# --- Counter variable to track keyword matches ---
COUNT=0

echo "============================================================"
echo "              LOG FILE ANALYZER                             "
echo "============================================================"
echo ""
echo "  Log file : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo ""

# --- Retry loop: keep asking for a valid file if not found ---
# This simulates a do-while pattern in bash using while + break
ATTEMPTS=0
MAX_ATTEMPTS=3

while [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
    if [ -f "$LOGFILE" ]; then
        # File found — break out of retry loop
        break
    else
        ATTEMPTS=$((ATTEMPTS + 1))
        echo "  [!] Attempt $ATTEMPTS/$MAX_ATTEMPTS: File not found: $LOGFILE"

        if [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; then
            # Ask user to provide an alternative file path
            read -p "  Enter a valid log file path (or press Enter to skip): " NEW_FILE
            # If user entered something, try that path instead
            if [ -n "$NEW_FILE" ]; then
                LOGFILE="$NEW_FILE"
            else
                # Try a fallback log file common on Ubuntu/WSL
                LOGFILE="/var/log/dpkg.log"
                echo "  Trying fallback: $LOGFILE"
            fi
        fi
    fi
done

# --- Final check after retry attempts ---
if [ ! -f "$LOGFILE" ]; then
    echo ""
    echo "  [✘] Could not find a valid log file after $MAX_ATTEMPTS attempts."
    echo "  Creating a sample log file for demonstration..."
    echo ""

    # Create a sample log to demonstrate the script's functionality
    LOGFILE="/tmp/sample_git_audit.log"
    cat > "$LOGFILE" << 'EOF'
2026-03-20 10:01:23 INFO  Git initialized repository successfully
2026-03-20 10:02:11 ERROR Could not resolve host: github.com
2026-03-20 10:03:45 INFO  Commit created: initial project setup
2026-03-20 10:04:02 WARNING Detached HEAD state detected
2026-03-20 10:05:17 ERROR Authentication failed for remote origin
2026-03-20 10:06:33 INFO  Branch 'main' set up to track remote
2026-03-20 10:07:48 ERROR Merge conflict in README.md
2026-03-20 10:08:55 INFO  Pull request merged successfully
2026-03-20 10:09:10 WARNING Untracked files in working directory
2026-03-20 10:10:22 ERROR Permission denied: cannot push to protected branch
EOF
    echo "  Sample log created at: $LOGFILE"
fi

echo ""
echo "------------------------------------------------------------"
echo "  SCANNING LOG FILE..."
echo "------------------------------------------------------------"
echo ""

# --- Check if the file is empty ---
if [ ! -s "$LOGFILE" ]; then
    echo "  [!] Log file is empty. Nothing to analyze."
    exit 0
fi

# --- Read the file line by line using while-read loop ---
# IFS= preserves leading/trailing whitespace in each line
# -r prevents backslash interpretation
while IFS= read -r LINE; do
    # If the line contains the keyword (case-insensitive), increment counter
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# --- Print summary ---
echo "  Keyword '$KEYWORD' found $COUNT time(s) in:"
echo "  $LOGFILE"
echo ""

# --- Print the last 5 matching lines using grep + tail ---
echo "------------------------------------------------------------"
echo "  LAST 5 MATCHING LINES:"
echo "------------------------------------------------------------"
grep -i "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r MATCH; do
    echo "  >> $MATCH"
done

echo ""
echo "------------------------------------------------------------"
echo "  SUMMARY STATISTICS"
echo "------------------------------------------------------------"
TOTAL_LINES=$(wc -l < "$LOGFILE")           # Total lines in file
echo "  Total lines in file : $TOTAL_LINES"
echo "  Lines with keyword  : $COUNT"

# --- Calculate percentage if total lines > 0 ---
if [ "$TOTAL_LINES" -gt 0 ]; then
    # Bash does integer math — multiply by 100 first for percentage
    PERCENT=$(( COUNT * 100 / TOTAL_LINES ))
    echo "  Match percentage    : $PERCENT%"
fi

echo ""
echo "============================================================"
