#!/bin/bash
# Script 3: Disk and Permission Auditor

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "=========================================="
echo "     DIRECTORY AUDIT REPORT"
echo "=========================================="
echo ""
printf "%-25s %-20s %-15s\n" "Directory" "Permissions/Owner" "Size"
echo "--------------------------------------------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" 2>/dev/null | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-25s %-20s %-15s\n" "$DIR" "$PERMS" "$SIZE"
    else
        echo "$DIR does not exist"
    fi
done

echo ""
echo "=========================================="
echo "FIREFOX CONFIGURATION"
echo "=========================================="
if [ -d "$HOME/.mozilla/firefox" ]; then
    echo "Firefox profile: $HOME/.mozilla/firefox"
else
    echo "No Firefox profile found"
fi
echo "=========================================="
