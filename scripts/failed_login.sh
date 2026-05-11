#!/bin/bash
echo "========================================="
echo "     FAILED SSH LOGIN ANALYZER"
echo "========================================="

echo ""
echo "Checking failed SSH login attempts..."
echo ""

grep "Failed password" /var/log/secure

echo ""
echo "========================================="
echo "TOTAL FAILED LOGIN ATTEMPTS"
echo "========================================="

grep "Failed password" /var/log/secure | wc -l

echo ""
echo "========================================="
echo "SUSPICIOUS IP ADDRESSES"
echo "========================================="

grep "Failed password" /var/log/secure | awk '{print $(NF-3)}' | sort | uniq -c | sort -nr
