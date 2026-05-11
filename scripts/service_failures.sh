#!/bin/bash

echo "========================================="
echo "       SERVICE FAILURE REPORT"
echo "========================================="

echo ""
echo "FAILED SERVICES"
echo "-----------------------------------------"

systemctl --failed

echo ""
echo "========================================="
echo "TOTAL FAILED SERVICES"
echo "========================================="

systemctl --failed | grep loaded | wc -l
