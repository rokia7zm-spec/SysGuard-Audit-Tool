#!/bin/bash

echo "--- 🛡️SysGuard: System Audit Report ---"

DISK_USAGE=$(df -h / | grep / | awk '{ print $5 }' | sed 's/%//')

echo " Checking Disk Usage..."
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "⚠️ WARNING: Disk usage is high ($DISK_USAGE%)!"
else
    echo " Disk usage is safe ($DISK_USAGE%)."
fi

echo "---------------------------------------"

echo " Current RAM Memory Usage:"
free -h | grep Mem | awk '{print "Used: " $3 " / Total: " $2}'

echo "---------------------------------------"

echo " Create a new System User?"
read -p "Enter username (or press Enter to skip): " NEW_USER

if [ -z "$NEW_USER" ]; then
    echo "No user was created."
else
    
    if [ $(id -u) -eq 0 ]; then
        useradd -m $NEW_USER
        echo "✅ User '$NEW_USER' created successfully."
    else
        echo "❌ Error: You must run this script with 'sudo' to create a user."
    fi
fi

echo "--- Audit Complete ---"
