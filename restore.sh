#!/usr/bin/env bash
set -e
: "${1:?Provide backup archive}"
read -r -p 'Restore may replace existing OS. Type RESTORE: ' answer
[ "$answer" = RESTORE ] || exit 1
proot-distro restore "$1"
