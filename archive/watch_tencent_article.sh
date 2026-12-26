#!/bin/sh
# 哨兵脚本：每小时检查一次腾讯新闻原文是否还活着，状态写入 status_log.txt
URL="https://news.qq.com/rain/a/20261225A0D8QS00"
LOG="/root/project/main/archive/status_log.txt"
UA="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36"
while true; do
  CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 15 -A "$UA" "$URL")
  echo "$(date '+%F %T') tencent_article HTTP $CODE" >> "$LOG"
  sleep 3600
done
