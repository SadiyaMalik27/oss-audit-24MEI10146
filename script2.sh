#!/bin/bash
# Script 2: FOSS Package Inspector

echo "=========================================="
echo "     FOSS PACKAGE INSPECTOR"
echo "=========================================="
echo ""

# Check if Firefox is installed
if command -v firefox &> /dev/null; then
    echo "✓ Firefox is INSTALLED on this system"
    echo ""
    echo "Version: $(firefox --version 2>/dev/null)"
    echo ""
    echo "Installation Location: $(which firefox)"
else
    echo "✗ Firefox is NOT installed on this system"
fi

echo ""
echo "=========================================="
echo "Philosophy Note:"
echo "=========================================="
echo ""
echo "🔥 Firefox - Born from Netscape's ashes in 2004"
echo ""
echo "License: MPL 2.0 (Mozilla Public License)"
echo ""
echo "Origin:"
echo "- 1998: Netscape releases source code"
echo "- 2002: Phoenix project starts"
echo "- 2004: Firefox 1.0 launches"
echo "- 8 million downloads in first 5 months"
echo ""
echo "Philosophy:"
echo "'The internet is a global public resource"
echo " that must remain open and accessible to all'"
echo ""
echo "Why It Matters:"
echo "- Only major browser not owned by a tech giant"
echo "- Non-profit foundation puts users first"
echo "=========================================="
