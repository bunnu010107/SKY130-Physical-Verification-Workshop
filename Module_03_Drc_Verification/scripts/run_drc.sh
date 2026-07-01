#!/bin/bash
# DRC Verification Script for Module 03
# This script automates DRC checking for all exercise layouts

echo "=== SKY130 DRC Verification Suite ==="
echo "Running DRC checks on exercise layouts..."

for file in exercises/*.mag; do
    echo "Checking DRC for: $file"
    magic -d XR -noconsole << EOF
    load $file
    drc check
    drc why
    drc find
    quit
EOF
done

echo "DRC verification complete. Review outputs above."
