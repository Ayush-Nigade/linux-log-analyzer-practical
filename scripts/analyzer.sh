#!/bin/bash

REPORT_DIR="/root/linux-log-analyzer/reports"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

REPORT_FILE="$REPORT_DIR/security_report_$DATE.txt"

echo "Generating Security Analysis Report..."

echo "=========================================" > $REPORT_FILE
echo " SMART LINUX LOG ANALYZER REPORT " >> $REPORT_FILE
echo "=========================================" >> $REPORT_FILE

echo "" >> $REPORT_FILE
echo "Generated On: $(date)" >> $REPORT_FILE

echo "" >> $REPORT_FILE
echo "=========================================" >> $REPORT_FILE
echo "FAILED LOGIN ANALYSIS" >> $REPORT_FILE
echo "=========================================" >> $REPORT_FILE

grep "Failed password" /var/log/secure >> $REPORT_FILE

echo "" >> $REPORT_FILE
echo "=========================================" >> $REPORT_FILE
echo "SSH LOGIN ANALYSIS" >> $REPORT_FILE
echo "=========================================" >> $REPORT_FILE

grep "Accepted password" /var/log/secure >> $REPORT_FILE

echo "" >> $REPORT_FILE
echo "=========================================" >> $REPORT_FILE
echo "FAILED SERVICES" >> $REPORT_FILE
echo "=========================================" >> $REPORT_FILE

systemctl --failed >> $REPORT_FILE

echo ""
echo "Report Generated Successfully"
echo "Location: $REPORT_FILE"
