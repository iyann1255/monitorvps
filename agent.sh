#!/bin/bash
# VPS Monitor Agent - jalankan di setiap VPS
# Usage: MONITOR_URL=http://your-server:3000 ./agent.sh

MONITOR_URL="${MONITOR_URL:-http://localhost:3000}"
INTERVAL="${INTERVAL:-30}"

while true; do
  HOSTNAME=$(hostname)
  IP=$(hostname -I | awk '{print $1}')
  CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)
  RAM_TOTAL=$(free -m | awk '/Mem:/{print $2}')
  RAM_USED=$(free -m | awk '/Mem:/{print $3}')
  RAM="${RAM_USED}/${RAM_TOTAL} MB"
  DISK=$(df -h / | awk 'NR==2{print $3"/"$2" ("$5")"}')
  UPTIME=$(uptime -p 2>/dev/null || uptime | awk -F'up ' '{print $2}' | awk -F',' '{print $1}')

  curl -s -X POST "$MONITOR_URL/api/report" \
    -H "Content-Type: application/json" \
    -d "{\"hostname\":\"$HOSTNAME\",\"ip\":\"$IP\",\"cpu\":$CPU,\"ram\":\"$RAM\",\"disk\":\"$DISK\",\"uptime\":\"$UPTIME\"}" > /dev/null

  sleep $INTERVAL
done
