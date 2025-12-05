#!/bin/bash

# SNS Topic ARN
SNS_TOPIC_ARN="arn:aws:sns:us-east-1:303713699681:monitor-alerts"

# S3 Bucket Name
BUCKET_NAME="project-monitor-bucket-12345"

# Threshold MB
THRESHOLD=50

# Get size in bytes
SIZE_BYTES=$(aws s3api list-objects --bucket "$BUCKET_NAME" --query "sum(Contents[].Size)" --output text)

# Handle empty / None
if [[ "$SIZE_BYTES" == "None" || -z "$SIZE_BYTES" ]]; then
    SIZE_BYTES=0
fi

# Convert to MB without bc (pure bash)
SIZE_MB=$(( SIZE_BYTES / 1024 / 1024 ))

# Send alert if above threshold
if (( SIZE_MB > THRESHOLD )); then
    MESSAGE="S3 Alert! Bucket '$BUCKET_NAME' size is ${SIZE_MB}MB (Threshold: ${THRESHOLD}MB)"
    /usr/local/bin/aws sns publish \
        --topic-arn "$SNS_TOPIC_ARN" \
        --message "$MESSAGE"
fi
