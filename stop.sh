#!/usr/bin/env bash
proot-distro login mraprguild -- tigervncserver -kill :2 || true
if [ -f "$HOME/.mraprguild-x11.pid" ]; then
 pid=$(cat "$HOME/.mraprguild-x11.pid")
 if [[ "$pid" =~ ^[0-9]+$ ]] && ps -p "$pid" -o args= | grep -q 'termux-x11'; then kill "$pid"; fi
 rm -f "$HOME/.mraprguild-x11.pid"
fi
