#!/bin/bash
# Script 1: System Identity Report

echo "=========================================="
echo "       SYSTEM IDENTITY REPORT"
echo "=========================================="
echo ""
echo "Distribution: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
echo "Kernel Version: $(uname -r)"
echo ""
echo "Logged-in User: $(whoami)"
echo "Home Directory: $HOME"
echo ""
echo "System Uptime: $(uptime -p)"
echo "Current Date/Time: $(date '+%A, %B %d, %Y %H:%M:%S')"
echo ""
echo "OS License: GPL v2 (Linux kernel license)"
echo "=========================================="
