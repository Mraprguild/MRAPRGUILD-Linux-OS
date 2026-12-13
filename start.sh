#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-x11}" in
 x11)
 command -v termux-x11 >/dev/null || { echo 'Install Termux:X11 or use bash start.sh vnc'; exit 1; }
 termux-x11 :1 > "$HOME/.mraprguild-x11.log" 2>&1 &
 echo $! > "$HOME/.mraprguild-x11.pid"
 trap 'kill "$(< "$HOME/.mraprguild-x11.pid")" 2>/dev/null || true; rm -f "$HOME/.mraprguild-x11.pid"' EXIT
 sleep 2
 am start -n com.termux.x11/com.termux.x11.MainActivity || true
 proot-distro login mraprguild --shared-tmp -- env DISPLAY=:1 dbus-launch --exit-with-session startxfce4
 ;;
 vnc)
 echo 'Connect VNC viewer to 127.0.0.1:5902. Set a password when prompted.'
 proot-distro login mraprguild -- bash -c 'tigervncserver :2 -localhost yes -geometry 1280x720 -depth 24 -xstartup /root/.vnc/xstartup -fg'
 ;;
 *) echo 'Usage: bash start.sh [x11|vnc]'; exit 1;;
esac
