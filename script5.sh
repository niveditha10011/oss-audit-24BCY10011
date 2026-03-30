#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Niveditha V A | Reg No: 24BCY10011
# Course: Open Source Software

# Alias demonstration (concept — aliases work in interactive shells only):
# alias today='date +%d\ %B\ %Y'

echo "======================================================"
echo "       Open Source Manifesto Generator"
echo "======================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open source philosophy statement."
echo ""

read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""
read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "  Error: All three questions must be answered."
    exit 1
fi

DATE=$(date '+%d %B %Y')
AUTHOR=$(whoami)
OUTPUT="manifesto_${AUTHOR}.txt"

echo "  Composing your manifesto..."
echo ""

echo "======================================================" > "$OUTPUT"
echo "   MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "   Written by: $AUTHOR" >> "$OUTPUT"
echo "   Date: $DATE" >> "$OUTPUT"
echo "======================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Every day, I rely on $TOOL — a tool built not by a" >> "$OUTPUT"
echo "  corporation chasing profit, but by people who believed" >> "$OUTPUT"
echo "  that knowledge and code should be shared freely." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  To me, freedom means $FREEDOM. That is the same spirit" >> "$OUTPUT"
echo "  that drives open source: the idea that software, like" >> "$OUTPUT"
echo "  knowledge, grows stronger when it is shared, not hoarded." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  I believe in contributing back to the commons that made" >> "$OUTPUT"
echo "  my own work possible. One day, I want to build $BUILD" >> "$OUTPUT"
echo "  and release it freely — so that someone else, somewhere," >> "$OUTPUT"
echo "  can stand on my shoulders the way I have stood on the" >> "$OUTPUT"
echo "  shoulders of every developer who came before me." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Open source is not just a license. It is a philosophy." >> "$OUTPUT"
echo "  It is the belief that the web, the tools, and the future" >> "$OUTPUT"
echo "  belong to everyone." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  — $AUTHOR | $DATE" >> "$OUTPUT"
echo "======================================================" >> "$OUTPUT"

echo "------------------------------------------------------"
echo "  Manifesto saved to: $OUTPUT"
echo "------------------------------------------------------"
echo ""
cat "$OUTPUT"
echo ""
echo "======================================================"
