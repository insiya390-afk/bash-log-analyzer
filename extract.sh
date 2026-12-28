#!/bin/bash

biz_date=$(date +%Y-%m-%d)
path="${1:-$HOME/downloads/logs}"
log="$path/sample_with_ips.log"

if [[ ! -r "$log" ]]; then
    echo "Cannot read $log"
    exit 1
fi  

awk '$4=="ERROR"' "$log" > error_"$biz_date"_logs.txt
echo "error logs: $(( $(wc -l < error_"$biz_date"_logs.txt)))"

awk '$4=="WARN"' "$log" > warn_"$biz_date"_logs.txt
echo "warn logs: $(( $(wc -l < warn_"$biz_date"_logs.txt)))"

awk '$6=="STATUS=FAILURE"' "$log" > failure_"$biz_date"_logs.txt
echo "status failure count:$(( $(wc -l < failure_"$biz_date"_logs.txt)))"

awk '$6=="STATUS=FAILURE" {split($5, parts, "="); print parts[2]}' "$log" > failed_"$biz_date"_jobs.txt
echo "saved failed jobs.."

awk '{
    split($5, j, "=")
    split($7, c, "=")
    if (j[1] == "JOB_NAME" && c[1] == "EXIT_CODE" && c[2] != 0) print j[2], c[2]
}' "$log" > non_zero_code_"$biz_date"_jobs.txt
echo "Non zero exit code jobs saved in non_zero_code_"$biz_date"_jobs.txt"

awk '{print $1}' "$log" | sort | uniq -c | sort -nr | head -n 3 > "$biz_date"_frequent_client_ips.txt
echo "Top 3 client IP addresses by request count saved in "$biz_date"_frequent_client_ips.txt"
