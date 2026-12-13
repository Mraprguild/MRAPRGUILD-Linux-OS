#!/bin/bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y xfce4 xfce4-terminal dbus-x11 tigervnc-standalone-server tigervnc-tools firefox-esr mousepad thunar ristretto parole git python3 nodejs npm php-cli build-essential htop fonts-noto-core adwaita-icon-theme
mkdir -p /usr/local/share/mraprguild /root/Desktop /root/.config/xfce4/xfconf/xfce-perchannel-xml /root/.vnc
cp /opt/mraprguild/desktop/wallpaper.svg /usr/local/share/mraprguild/
cp /opt/mraprguild/desktop/xfce4-desktop.xml /root/.config/xfce4/xfconf/xfce-perchannel-xml/
cp /opt/mraprguild/desktop/xsettings.xml /root/.config/xfce4/xfconf/xfce-perchannel-xml/
cat > /root/.vnc/xstartup <<'VNC'
#!/bin/sh
unset SESSION_MANAGER DBUS_SESSION_BUS_ADDRESS
exec dbus-launch --exit-with-session startxfce4
VNC
chmod +x /root/.vnc/xstartup
cat > /root/Desktop/JARVIS.desktop <<'APP'
[Desktop Entry]
Type=Application
Name=JARVIS AI (Termux)
Exec=xfce4-terminal --hold -e "bash -c 'echo Switch to Android Termux and run bash jarvis.sh from the project folder'"
Icon=utilities-terminal
Terminal=false
APP
chmod +x /root/Desktop/JARVIS.desktop
