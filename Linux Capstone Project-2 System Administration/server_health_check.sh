#!/bin/bash

LOG_FILE="/var/log/health_check.log"

{
    echo "======================================"
    echo "SERVER HEALTH CHECK"
    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "======================================"

    echo
    echo "1. NGINX SERVICE"
    systemctl is-active nginx

    echo
    echo "2. FIREWALL SERVICE"
    systemctl is-active firewalld

    echo
    echo "3. PORT STATUS"
    ss -tln | grep -E ':(80|22)[[:space:]]'

    echo
    echo "4. DISK USAGE"
    df -h /

    echo
    echo "5. MEMORY USAGE"
    free -h

    echo
    echo "6. HTTP RESPONSE"
    curl -s -o /dev/null -w "HTTP Status: %{http_code}\n" http://localhost

    echo
    echo "Health check completed."
    echo "======================================"
} >> "$LOG_FILE" 2>&1
