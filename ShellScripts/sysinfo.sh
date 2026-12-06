#!/usr/bin/env bash
# Author: Harsh Raj Jha (HRJ2008)
# Purpose: Print a formatted system information report.

set -euo pipefail
export LC_ALL=C

student_name="Harsh Raj Jha"
roll_number="2601010180"

for dependency in lscpu free ps; do
  if ! command -v "$dependency" >/dev/null 2>&1; then
    printf 'Error: required Linux command is missing: %s\n' "$dependency" >&2
    exit 1
  fi
done

cpu_details=$(lscpu)
cpu_model=$(awk -F: '$1 == "Model name" {sub(/^[[:space:]]+/, "", $2); print $2; exit}' <<< "$cpu_details")
logical_cpus=$(awk -F: '$1 == "CPU(s)" {print $2 + 0; exit}' <<< "$cpu_details")
physical_cores=$(lscpu -p=Core,Socket | awk -F, '!/^#/ && $1 ~ /^[0-9]+$/ && $2 ~ /^[0-9]+$/ {seen[$1 "," $2] = 1} END {for (pair in seen) count++; if (count) print count}')
memory_values=$(free -h | awk '$1 == "Mem:" {print $2, $3}')
read -r total_memory used_memory <<< "$memory_values"
processes=$(ps -eo pid=,comm=,%cpu= | sort -k3,3nr)

printf '%s\n' "============================================================"
printf ' SYSTEM INFORMATION REPORT\n'
printf ' Student : %s\n' "$student_name"
printf ' Roll No.: %s\n' "$roll_number"
printf ' Date    : %s\n' "$(date '+%A, %d %B %Y %H:%M:%S %Z')"
printf '%s\n' "============================================================"
printf 'CPU model : %s\n' "${cpu_model:-Unavailable}"
printf 'CPU cores : %s physical cores visible to Linux, %s logical CPUs\n' "${physical_cores:-unknown}" "$logical_cpus"
printf 'Memory    : %s total, %s used\n' "$total_memory" "$used_memory"
printf '\nTop 3 processes by CPU usage:\n'
printf '%7s %-20s %s\n' 'PID' 'COMMAND' '%CPU'
head -n 3 <<< "$processes"
printf '%s\n' "============================================================"
printf 'Report generated successfully.\n'

