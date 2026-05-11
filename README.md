# Smart Linux Log Analyzer

A shell-based Linux security monitoring and log analysis tool developed on RHEL Linux.

---

## Features

- Failed SSH login detection
- SSH activity monitoring
- Suspicious IP identification
- Failed service monitoring
- Automated security report generation
- Cron job automation

---

## Technologies Used

- RHEL Linux
- Bash Scripting
- Linux System Logs
- Cron Jobs
- Git & GitHub

---

## Project Structure

linux-log-analyzer/
│
├── scripts/
│   ├── failed_login.sh
│   ├── ssh_monitor.sh
│   ├── service_failures.sh
│   └── analyzer.sh
│
├── reports/
├── screenshots/
├── docs/
└── README.md

---

## How to Run

### Step 1 — Move to Scripts Directory

```bash
cd /root/linux-log-analyzer/scripts
```

---

### Run Failed Login Analyzer

```bash
./failed_login.sh
```

This script:
- Detects failed SSH login attempts
- Displays suspicious IP addresses
- Counts total failed login attempts

---

### Run SSH Monitor

```bash
./ssh_monitor.sh
```

This script:
- Monitors successful SSH logins
- Displays login source IP addresses
- Tracks SSH access activity

---

### Run Service Failure Detector

```bash
./service_failures.sh
```

This script:
- Detects failed system services
- Displays inactive or crashed services
- Helps monitor system health

---

### Run Complete Security Analyzer

```bash
./analyzer.sh
```

This script:
- Executes complete log analysis
- Generates automated security reports
- Stores reports inside reports/ directory

---


## Security Monitoring Capabilities

- SSH attack detection
- Unauthorized login tracking
- Suspicious IP analysis
- System service monitoring
- Automated auditing
- Linux log parsing

---


