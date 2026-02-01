#!/bin/sh

LOG=/app/data/app_logs.log

echo "$(date) -- My app started" >> $LOG

logger "logger-- My app started"

while true; do
  echo -e "HTTP/1.1 200 OK\n\nHello from my server" | nc -l -p 80
  echo "$(date) -- HTTP request has been received" >> $LOG
  logger -p user.info -t muscript "logger-- HTTP request has been received" >> $LOG
done