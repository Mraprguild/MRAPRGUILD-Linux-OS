#!/usr/bin/env bash
set -e
proot-distro backup --output "${1:-mraprguild-backup.tar.gz}" mraprguild
