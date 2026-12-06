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

source_folder=$(cd -- "$source_folder" && pwd -P) || exit 2
source_parent=$(dirname "$source_folder")
source_name=$(basename "$source_folder")
backup_directory="$HOME/DeveloperPortfolio_Backups"
timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
backup_filename="backup_${timestamp}.tar.gz"
mkdir -p -- "$backup_directory" || exit 3
backup_directory=$(cd -- "$backup_directory" && pwd -P) || exit 3
backup_path="$backup_directory/$backup_filename"
log_path="$backup_directory/backup.log"

if [[ "$source_folder" == / || "$backup_directory/" == "$source_folder/"* ]]; then
  printf 'Error: the backup directory is inside the source folder.\n' >&2
  exit 3
fi

temporary_archive=$(mktemp "$backup_directory/.backup_${timestamp}.XXXXXX") || exit 3
trap 'rm -f -- "$temporary_archive"' EXIT

if tar -czf "$temporary_archive" -C "$source_parent" -- "$source_name" &&
   ln -- "$temporary_archive" "$backup_path"; then
  backup_size=$(du -h -- "$backup_path" | awk '{print $1}') || exit 3
  printf '%s | SUCCESS | %s | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$source_folder" "$backup_filename" >> "$log_path" || exit 3
  printf 'Backup created successfully: %s (%s)\n' "$backup_filename" "$backup_size"
else
  result=$?
  printf 'Error: backup creation failed for %s\n' "$source_folder" >&2
  printf '%s | FAILED | %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$source_folder" >> "$log_path"
  exit "$result"
fi

