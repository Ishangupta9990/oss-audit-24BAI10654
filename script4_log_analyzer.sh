#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Ishan Gupta | Course: Open Source Software
# Description: Reads a log file line by line, counts keyword
#              occurrences, prints matching lines, and retries
#              if the file is empty.
# Usage: ./script4_log_analyzer.sh /var/log/syslog [keyword]
#        ./script4_log_analyzer.sh /var/log/messages ERROR
# ============================================================

# --- Accept command-line arguments ---
LOGFILE=$1                   # First argument: path to log file
KEYWORD=${2:-"error"}        # Second argument: keyword to search (default: "error")

# --- Counter variable to track keyword matches ---
COUNT=0
MAX_DISPLAY=5                # Maximum number of matching lines to display
RETRY_LIMIT=3                # Maximum number of retry attempts for empty file

echo "================================================="
echo "         LOG FILE ANALYZER"
echo "================================================="
echo ""

# --- Validate: check that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Validate: check that the file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  Error: File '$LOGFILE' not found."
    echo "  Common log files to try:"
    echo "    /var/log/syslog      (Debian/Ubuntu)"
    echo "    /var/log/messages    (RHEL/CentOS/Fedora)"
    echo "    /var/log/kern.log    (kernel messages)"
    exit 1
fi

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD' (case-insensitive)"
echo ""

# ============================================================
# Do-while style retry loop: retry if file is empty
# Bash doesn't have a native do-while, so we simulate it
# using a while loop with a counter and break condition.
# ============================================================
ATTEMPT=1
while true; do
    # Check if file is empty (zero bytes)
    if [ ! -s "$LOGFILE" ]; then
        echo "  [Attempt $ATTEMPT/$RETRY_LIMIT] File is empty. Waiting 2 seconds..."
        sleep 2
        ATTEMPT=$((ATTEMPT + 1))

        # Exit after max retries
        if [ $ATTEMPT -gt $RETRY_LIMIT ]; then
            echo "  File remains empty after $RETRY_LIMIT attempts. Exiting."
            exit 1
        fi
    else
        # File has content — break out of the retry loop
        break
    fi
done

echo "  Scanning log file..."
echo ""

# ============================================================
# Main analysis: while-read loop
# Read the log file line by line using IFS= to preserve
# spaces, and -r to prevent backslash interpretation.
# ============================================================

# Temporary file to store matching lines
MATCH_FILE=$(mktemp)

while IFS= read -r LINE; do
    # Use grep -iq for case-insensitive matching
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))           # Increment counter
        echo "$LINE" >> "$MATCH_FILE"  # Save matching line for display
    fi
done < "$LOGFILE"

# --- Summary output ---
echo "  -----------------------------------------------"
echo "  RESULT: Keyword '$KEYWORD' found $COUNT times"
echo "          in $(wc -l < "$LOGFILE") total lines."
echo "  -----------------------------------------------"
echo ""

# --- Display the last N matching lines ---
if [ $COUNT -gt 0 ]; then
    echo "  Last $MAX_DISPLAY matching lines:"
    echo "  -----------------------------------"
    tail -$MAX_DISPLAY "$MATCH_FILE" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
    echo ""
else
    echo "  No lines matched keyword '$KEYWORD'."
    echo "  Try a different keyword, e.g.: ERROR, WARNING, FAILED, info"
fi

# --- File statistics ---
echo "  -----------------------------------------------"
echo "  File Stats:"
echo "  Size   : $(du -sh "$LOGFILE" | cut -f1)"
echo "  Lines  : $(wc -l < "$LOGFILE")"
echo "  Words  : $(wc -w < "$LOGFILE")"
echo "  -----------------------------------------------"

# --- Clean up temp file ---
rm -f "$MATCH_FILE"

echo ""
echo "  Analysis complete."
echo "================================================="
