#!/bin/bash

# ==============================
# Basic Server Monitoring Script
# ==============================

EMAIL="receiver@example.com"


HOSTNAME=$(hostname)
DATE=$(date "+%Y-%m-%d %H:%M:%S")

CPU_THRESHOLD=80
RAM_THRESHOLD=80
DISK_THRESHOLD=80
SERVICE_NAME="nginx"

ALERT_MESSAGE=""

# ==============================
# Check CPU Usage
# ==============================

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)

if [ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ]; then
    ALERT_MESSAGE+="CPU usage is high: ${CPU_USAGE}%\n"
fi

# ==============================
# Check RAM Usage
# ==============================

RAM_USAGE=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100}')

if [ "$RAM_USAGE" -ge "$RAM_THRESHOLD" ]; then
    ALERT_MESSAGE+="RAM usage is high: ${RAM_USAGE}%\n"
fi

# ==============================
# Check Disk Usage
# ==============================

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    ALERT_MESSAGE+="Disk usage is high: ${DISK_USAGE}%\n"
fi

# ==============================
# Check Service Status
# ==============================

systemctl is-active --quiet "$SERVICE_NAME"

if [ $? -ne 0 ]; then
    ALERT_MESSAGE+="Service $SERVICE_NAME is DOWN\n"
fi

# ==============================
# Send Email Alert
# ==============================

if [ ! -z "$ALERT_MESSAGE" ]; then
    SUBJECT="[ALERT] Server Issue on $HOSTNAME"

    BODY="
Server Monitoring Alert

Hostname: $HOSTNAME
Time: $DATE

Issues detected:
$(echo -e "$ALERT_MESSAGE")

Current Status:
CPU Usage: ${CPU_USAGE}%
RAM Usage: ${RAM_USAGE}%
Disk Usage: ${DISK_USAGE}%
Service Checked: $SERVICE_NAME
"

    echo -e "$BODY" | sudo mail -s "$SUBJECT" "$EMAIL"
fi
