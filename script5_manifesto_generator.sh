#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Ishan Gupta | Course: Open Source Software
# Description: Asks the user three questions interactively,
#              then generates a personalised open-source
#              philosophy statement and saves it to a .txt file.
#
# Concepts used:
#   - 'read' for interactive user input
#   - String concatenation to build a paragraph
#   - Writing to a file using > and echo
#   - 'date' command for timestamp
#   - Aliases: demonstrated below as a comment (aliases are
#     shell shortcuts, e.g. alias ll='ls -la'; they are
#     session-scoped and typically defined in ~/.bashrc)
# ============================================================

# ============================================================
# Alias concept demonstration (comment — aliases are
# interactive-shell features and don't run in scripts by
# default, but we can enable them with 'shopt -s expand_aliases')
# Example alias we COULD use:  alias today='date +%d\ %B\ %Y'
# ============================================================
shopt -s expand_aliases             # Enable aliases in script
alias today='date "+%d %B %Y"'     # Alias for clean date format
alias greet='echo "  Welcome,"'     # Alias for greeting line

echo "================================================="
echo "    OPEN SOURCE MANIFESTO GENERATOR"
echo "================================================="
echo ""
echo "  Answer three questions to generate your personal"
echo "  open source philosophy statement."
echo ""
echo "  Be honest — this is YOUR manifesto, not a template."
echo "-------------------------------------------------"
echo ""

# --- Question 1: Using 'read -p' for inline prompt ---
read -p "  1. Name one open-source tool you use every day: " TOOL

# --- Validate input: don't allow empty answers ---
while [ -z "$TOOL" ]; do
    echo "  Please enter a tool name."
    read -p "  1. Name one open-source tool you use every day: " TOOL
done

# --- Question 2 ---
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

while [ -z "$FREEDOM" ]; do
    echo "  Please enter one word."
    read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
done

# --- Question 3 ---
read -p "  3. Name one thing you would build and share freely: " BUILD

while [ -z "$BUILD" ]; do
    echo "  Please enter something you would build."
    read -p "  3. Name one thing you would build and share freely: " BUILD
done

echo ""
echo "-------------------------------------------------"
echo "  Generating your manifesto..."
echo "-------------------------------------------------"
echo ""

# --- Get current date using the alias we defined ---
DATE=$(today)

# --- Output filename: personalised with username ---
OUTPUT="manifesto_$(whoami).txt"

# ============================================================
# Build the manifesto using string concatenation
# Each echo appends (>>) to the output file.
# The first echo uses > to create/overwrite the file cleanly.
# ============================================================

# Create / overwrite the file with the header
echo "=================================================" > "$OUTPUT"
echo "     MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "     Generated: $DATE" >> "$OUTPUT"
echo "     By: $(whoami)" >> "$OUTPUT"
echo "=================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Compose the main paragraph using the user's three answers
echo "Every day, I rely on $TOOL — a piece of software that" >> "$OUTPUT"
echo "someone built, documented, and gave away freely. That act" >> "$OUTPUT"
echo "of generosity is not naive. It is a deliberate choice rooted" >> "$OUTPUT"
echo "in the belief that $FREEDOM — real $FREEDOM — means the" >> "$OUTPUT"
echo "freedom to read, modify, and share the tools we depend on." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "I have benefited from the work of countless contributors" >> "$OUTPUT"
echo "I will never meet. In return, I commit to giving something" >> "$OUTPUT"
echo "back. If I build $BUILD, I will not lock it away. I will" >> "$OUTPUT"
echo "share it — because knowledge compounds when it is open," >> "$OUTPUT"
echo "and shrinks when it is hoarded." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Open source is not just a licensing model. It is a statement" >> "$OUTPUT"
echo "about what kind of world we want to build together." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "=================================================" >> "$OUTPUT"
echo "  'Given enough eyeballs, all bugs are shallow.'" >> "$OUTPUT"
echo "                        — Eric S. Raymond" >> "$OUTPUT"
echo "=================================================" >> "$OUTPUT"

# --- Confirm and display the manifesto ---
echo "  Manifesto saved to: $OUTPUT"
echo ""
echo "================================================="
cat "$OUTPUT"
echo ""
echo "================================================="
echo "  Share it. Fork it. Make it yours."
echo "================================================="
