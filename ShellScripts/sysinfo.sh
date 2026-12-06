#!/usr/bin/env bash
# Author: Harsh Raj Jha (HRJ2008)
# Purpose: Print a formatted system information report.

set -o nounset
set -o pipefail

student_name="Harsh Raj Jha"
roll_number="REPLACE_WITH_ROLL_NUMBER"

if command -v lscpu >/dev/null 2>&1; then
  cpu_model=$(lscpu | awk -F: '/Model name/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}')
  cpu_cores=$(lscpu | awk -F: '/^CPU\(s\)/ {gsub(/[[:space:]]/, "", $2); print $2; exit}')
else
  cpu_model=$(awk -F: '/model name/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}' /proc/cpuinfo)
  cpu_cores=$(getconf _NPROCESSORS_ONLN)
fi

memory_values=$(free -h | awk '/^Mem:/ {print $2 "|" $3}')
total_memory=${memory_values%%|*}
used_memory=${memory_values##*|}

printf '%s\n' "============================================================"
printf ' SYSTEM INFORMATION REPORT\n'
printf ' Student : %s\n' "$student_name"
printf ' Roll No.: %s\n' "$roll_number"
printf ' Date    : %s\n' "$(date '+%A, %d %B %Y %H:%M:%S %Z')"
printf '%s\n' "============================================================"
printf 'CPU model : %s\n' "$cpu_model"
printf 'CPU cores : %s\n' "$cpu_cores"
printf 'Memory    : %s total, %s used\n' "$total_memory" "$used_memory"
printf '\nTop 3 processes by CPU usage:\n'
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
printf '%s\n' "============================================================"
printf 'Report generated successfully.\n'

