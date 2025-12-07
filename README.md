# Service Watchdog

** real-world Linux + Bash project for automated service monitoring and self-healing.**

---

## Overview

Service Watchdog automatically monitors critical services on a Linux server, detects failures, and restarts them if needed. It logs all events and can be scheduled to run automatically using systemd timers.

**Key Features:**
- Monitors multiple services (`ssh`, `cron`, etc.)
- Automatically restarts failed services (self-healing)
- Logs all events with timestamps
- Fully automated with systemd timer (runs every 5 minutes)
- Runs on boot and continues monitoring without manual intervention

---

## Project Structure

service-watchdog/
├── health_check.sh # Main monitoring script
├── logs/ # Log files
├── config/ # Configuration file with monitored services
└── systemd/ # systemd service + timer files


---

## Setup Instructions

1. Clone the project:

```bash
git clone <your-repo-url>
cd service-watchdog

2. Make the script executable:

chmod +x health_check.sh

3. Edit config/config.env to add your services:

SERVICES=("ssh" "cron" "nginx" "mysql")

4. Install systemd service & timer:

sudo cp systemd/service-watchdog.service /etc/systemd/system/
sudo cp systemd/service-watchdog.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now service-watchdog.timer

5. Check timer status:

systemctl status service-watchdog.timer

6. View logs:

tail -f logs/agent.log

Real-World Use:

# Ideal for Linux server admins, DevOps, and cloud engineers

# Prevents downtime by automatically restarting failed services

# Can be extended to monitor any custom service

Skills Demonstrated:

# Bash scripting

# Linux system administration

# Systemd service & timer automation

# Logging & monitoring

# Real-world problem-solving

Author:

Sam
# Linux + Bash enthusiast | Beginner DevOps projects


3. Save and exit:  
- CTRL + O → ENTER → CTRL + X  

---

## **Step 2 — Push to GitHub (optional but recommended)**

1. Initialize git repository:

```bash
cd ~/projects/service-watchdog
git init
git add .
git commit -m "Initial commit: Service Watchdog project"

2. Create a repository on GitHub (e.g., service-watchdog) and follow instructions:

git remote add origin <your-github-repo-url>
git branch -M main
git push -u origin main
