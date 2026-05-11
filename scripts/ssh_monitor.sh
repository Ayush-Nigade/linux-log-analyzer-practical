#!/bin/bash

echo "========================================="
echo "         SSH LOGIN MONITOR"
echo "========================================="

echo ""
echo "Successful SSH Login Attempts"
echo "-----------------------------------------"

grep "Accepted password" /var/log/secure

echo ""
echo "========================================="
echo "TOTAL SUCCESSFUL SSH LOGINS"
echo "========================================="

grep "Accepted password" /var/log/secure | wc -l

echo ""
echo "========================================="
echo "SSH SOURCE IP ADDRESSES"
echo "========================================="

grep "Accepted password" /var/log/secure | awk '{print $(NF-3)}' | sort | uniq -c | sort -nr
