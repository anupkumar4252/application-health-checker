#!/bin/bash

# Application Health Checker

URL=$1
DATE=$(date "+%Y-%m-%d %H:%M:%S")
LOG_DIR="logs"
LOG_FILE="$LOG_DIR/health.log"

# Check URL argument
if [ -z "$URL" ]; then
    echo "Usage: $0 <URL>"
    exit 1
fi

# Create log directory
mkdir -p "$LOG_DIR"

# Check application HTTP status
HTTP_STATUS=$(curl -L -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

# Check application status
if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ || "$HTTP_STATUS" =~ ^3[0-9][0-9]$ ]]; then
    STATUS="UP"
else
    STATUS="DOWN"
fi

# Display result
echo "$DATE | Application $STATUS | URL: $URL | HTTP Status: $HTTP_STATUS"

# Save result in log file
echo "$DATE | Application $STATUS | URL: $URL | HTTP Status: $HTTP_STATUS" >> "$LOG_FILE"
