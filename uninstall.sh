#!/usr/bin/env bash
set -e
read -r -p 'Delete MRAPRGUILD Debian environment and its data? Type DELETE: ' answer
[ "$answer" = DELETE ] || exit 1
proot-distro remove mraprguild
