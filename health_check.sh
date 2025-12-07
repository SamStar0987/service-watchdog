#!/bin/bash

# Load configuration
source config/config.env

LOG_FILE="logs/agent.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "$TIMESTAMP : Starting health check..." >> "$LOG_FILE"

for SVC in "${SERVICES[@]}"; do
    if systemctl is-active --quiet "$SVC"; then
        echo "$TIMESTAMP : $SVC is running" >> "$LOG_FILE"
    else
        echo "$TIMESTAMP : ERROR - $SVC is NOT running, attempting restart..." >> "$LOG_FILE"
        
        systemctl restart "$SVC"
        
        if systemctl is-active --quiet "$SVC"; then
            echo "$TIMESTAMP : SUCCESS - $SVC restarted" >> "$LOG_FILE"
        else
            echo "$TIMESTAMP : FAILED - $SVC could not be restarted" >> "$LOG_FILE"
        fi
    fi
done
