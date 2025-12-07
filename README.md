# 🛡️ Service Watchdog

** powerful Linux + Bash project for automated service monitoring and self-healing.**

---

## 🇬🇧 Overview

Service Watchdog is a **robust monitoring tool** designed for Linux servers. It automatically checks the health of critical services, restarts them if they fail, and logs all activities. Perfect for aspiring DevOps engineers, system administrators, or anyone looking to showcase practical Linux skills.  

**Key Features:**
- ✅ Monitors multiple services (`ssh`, `cron`, and custom services)  
- 🔄 Automatically restarts failed services (self-healing)  
- 📝 Logs all events with timestamps  
- ⏱️ Fully automated via systemd timer (runs every 5 minutes)  
- 🚀 Starts on boot and continuously monitors without manual intervention  

---

## 📂 Project Structure

service-watchdog/
├── health_check.sh # Main monitoring script
├── logs/ # Log files (auto-generated)
├── config/ # Configuration folder with monitored services
└── systemd/ # systemd service + timer files

---

## ⚡ Setup Instructions

**1. Clone the repository:**

```bash
git clone https://github.com/SamStar0987/service-watchdog.git
cd service-watchdog

2. Make the script executable:
chmod +x health_check.sh

3. Edit the configuration (optional) to add services you want to monitor:
nano config/config.env

Example:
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

🌍 Real-World Application

# Service Watchdog is ideal for Linux server admins, DevOps practitioners, and cloud engineers.

# Prevents downtime by automatically restarting critical services

# Monitors essential services continuously

# Demonstrates practical automation skills highly valued in the workplace

🛠️ Skills Demonstrated

# Bash scripting

# Linux system administration

# Systemd service & timer automation

# Logging & monitoring

# Real-world problem-solving

🎯 Description
# Service Watchdog

Developed a Linux + Bash automated service monitoring and self-healing tool. Monitors critical services, automatically restarts failed services, logs events, and runs via systemd timer every 5 minutes. Demonstrates practical DevOps skills, Linux administration, automation, and real-world problem-solving.

✍  Author

Sam
Linux + Bash enthusiast | DevOps projects

📌 Notes

# logs/ folder is excluded from GitHub via .gitignore

# You can add additional services in config/config.env

# Timer runs every 5 minutes but can be adjusted in service-watchdog.timer

