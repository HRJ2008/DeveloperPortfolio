#!/usr/bin/env bash
# Author: Harsh Raj Jha (HRJ2008)
# Purpose: Create a timestamped compressed backup of a folder.

set -o nounset
set -o pipefail

if [[ $# -ne 1 ]]; then
  printf 'Usage: ./backup.sh <folder>\n' >&2
  exit 1
fi

source_folder=$1
if [[ ! -d "$source_folder" ]]; then
  printf 'Error: folder does not exist: %s\n' "$source_folder" >&2
  exit 2
fi

source_folder=$(cd "$source_folder" && pwd -P)
source_parent=$(dirname "$source_folder")
source_name=$(basename "$source_folder")
backup_directory="$HOME/DeveloperPortfolio_Backups"
timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
backup_filename="backup_${timestamp}.tar.gz"
backup_path="$backup_directory/$backup_filename"
log_path="$backup_directory/backup.log"

mkdir -p "$backup_directory"

if tar -czf "$backup_path" -C "$source_parent" "$source_name"; then
  backup_size=$(du -h "$backup_path" | awk '{print $1}')
  printf 'Backup created successfully: %s (%s)\n' "$backup_filename" "$backup_size"
  printf '%s | SUCCESS | %s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$source_folder" "$backup_filename" >> "$log_path"
else
  result=$?
  printf 'Error: backup creation failed for %s\n' "$source_folder" >&2
  printf '%s | FAILED | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$source_folder" >> "$log_path"
  exit "$result"
fi

