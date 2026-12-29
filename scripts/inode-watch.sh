#!/bin/sh
set -eu
max="${MAX_LINES:-40}"
cur=$(mktemp)
for p in $1; do df -i "$p" | awk 'NR==2 {print $6, $5}'; done | sort > "$cur"
if [ -f /tmp/inode.prev ]; then
  diff -u /tmp/inode.prev "$cur" | head -n "$max" || true
fi
mv "$cur" /tmp/inode.prev