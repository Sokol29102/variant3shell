#!/bin/bash
#варіант3

if [ $# -ne 2 ]; then
  echo "Usage: $0 <directory> <substring>"
  exit 1
fi
dir=$1
substr=$2
if [ ! -d "$dir" ]; then
  echo "Error: directory not found"
  exit 1
fi
LC_ALL=C find "$dir" -type f -name "*${substr}*" -printf "%s|%p\n" \
  | LC_ALL=C sort -t'|' -k1,1n -k2,2 \
  | cut -d'|' -f2-
