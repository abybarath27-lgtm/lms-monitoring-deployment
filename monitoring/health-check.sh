#!/bin/bash

echo "======================================"
echo "       LMS HEALTH CHECK"
echo "======================================"

echo ""
echo "Checking LMS..."

STATUS=$(curl -s -o /dev/null -w "%{http_code}" https://3-106-242-201.nip.io)

echo "HTTP Status: $STATUS"

if [ "$STATUS" = "200" ] || [ "$STATUS" = "301" ] || [ "$STATUS" = "302" ]; then
    echo "LMS: HEALTHY"
else
    echo "LMS: CHECK FAILED"
fi

echo ""
echo "Docker Containers:"
docker ps --format "table {{.Names}}\t{{.Status}}"

echo ""
echo "Disk:"
df -h /

echo ""
echo "Memory:"
free -h

echo ""
echo "======================================"
echo "Health check completed"
echo "======================================"
