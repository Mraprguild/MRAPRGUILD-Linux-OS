#!/usr/bin/env bash
set -e
proot-distro login mraprguild -- bash -c 'apt-get update && apt-get upgrade -y'
