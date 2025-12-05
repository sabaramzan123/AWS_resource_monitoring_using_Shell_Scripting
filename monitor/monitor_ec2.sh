#!/bin/bash

# Cron PATH fix
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

# SNS Topic ARN
SNS_TOPIC_ARN="arn:aws:sns:us-east-1:303713699681:monitor-alerts"

# 60 seconds ke liye CPU high karna
/usr/bin/yes > /dev/null &
YES_PID=$!

# Wait 10 seconds for CPU load
sleep 10

# CPU usage check
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
THRESHOLD=50.0

# Agar threshold exceed ho jaye to SNS alert
if (( $(echo "$CPU_USAGE > $THRESHOLD" | bc -l) )); then
  /usr/local/bin/aws sns publish \
    --topic-arn "$SNS_TOPIC_ARN" \
    --message "High CPU Alert! Usage: $CPU_USAGE%"
fi

# Remaining 50 seconds sleep
sleep 50

# CPU load stop
kill $YES_PID 2>/dev/null
