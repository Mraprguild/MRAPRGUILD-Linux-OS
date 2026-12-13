# MRAPRGUILD Linux OS v1.0

**Debian • XFCE4 • Android • Termux • Gemini JARVIS AI**

![Version](https://img.shields.io/badge/Version-1.0.0-blue)
![Platform](https://img.shields.io/badge/Platform-Android-green)
![Linux](https://img.shields.io/badge/Linux-Debian-red)
![Root](https://img.shields.io/badge/Root-Not%20Required-orange)

## 1. About
MRAPRGUILD Linux OS is a customized Debian desktop environment for Android using Termux and PRoot, with XFCE4, custom desktop branding and a Gemini JARVIS AI assistant.

## 2. System requirements
| Requirement | Recommended |
|---|---|
| Android | 10+ |
| Architecture | ARM64 |
| RAM | 6–8 GB |
| Storage | 15–20 GB free |
| Internet | Wi-Fi recommended |
| Root | Not required |

## 3. Required applications
- [Termux](https://f-droid.org/packages/com.termux/)
- [Termux:API](https://f-droid.org/packages/com.termux.api/)
- [Termux:X11](https://github.com/termux/termux-x11/releases)
- [Optional VNC Viewer](https://github.com/gujjwal00/avnc)

Install Termux and Termux:API from the same distribution source.

## 4. Prepare Termux
```bash
pkg update && pkg upgrade -y
pkg install git python nano wget curl unzip -y
pkg install proot-distro termux-api -y
termux-setup-storage
```
Allow storage permission when prompted. Keep the project in Termux home, not shared storage.

## 5. Clone GitHub project
```bash
cd ~
git clone https://github.com/Mraprguild/MRAPRGUILD-Linux-OS.git
cd MRAPRGUILD-Linux-OS
```

## 6. Install Linux OS
```bash
chmod +x *.sh
bash install.sh
```
The installer downloads Debian, XFCE4, Termux:X11, TigerVNC, Firefox ESR, Thunar, Mousepad, Python, Node.js, npm, PHP, Git, C/C++ development tools, HTOP, Ristretto, Parole and MRAPRGUILD branding. Installation time depends on internet and device performance.

## 7. Start Termux:X11 desktop
Install the Android APK from the official Termux:X11 releases page. If the command is missing:
```bash
pkg install x11-repo -y
pkg install termux-x11-nightly -y
```
Start:
```bash
cd ~/MRAPRGUILD-Linux-OS
bash start.sh x11
```
Open the Termux:X11 Android application if it does not open automatically. Keep the Termux session running.

## 8. VNC fallback
```bash
cd ~/MRAPRGUILD-Linux-OS
bash start.sh vnc
```
Create a VNC password when prompted. Open your viewer:
- Name: MRAPRGUILD Linux OS
- Address: 127.0.0.1
- Port: 5902
- Password: Your VNC password

Local connections only; never expose VNC directly to the internet.

## 9. Configure JARVIS AI
Create a key at https://aistudio.google.com/apikey. In native Termux:
```bash
cd ~/MRAPRGUILD-Linux-OS
nano jarvis/.env
```
```env
GEMINI_API_KEY=your_api_key
GEMINI_MODEL=auto
JARVIS_LANGUAGE=ta
```
Save with CTRL+X, Y, Enter.
```bash
chmod 600 jarvis/.env
```
Never upload your API key to GitHub. Gemini quotas and charges depend on your account.

## 10. Start JARVIS
```bash
bash jarvis.sh
```
| Command | Description |
|---|---|
| /voice | Voice assistant |
| /text | Text assistant |
| /ta | Tamil language |
| /en | English language |
| /time | Date and time |
| /battery | Battery information |
| /open URL | Open website |
| /reset | Reset conversation |
| /exit | Exit assistant |

Voice requires Termux:API, microphone permission, Android speech recognition and compatible TTS. Voice is turn-based, not Gemini Live. The desktop shortcut provides instructions to switch to native Termux.

## 11. Enter Debian terminal
```bash
proot-distro login mraprguild
cat /etc/os-release
uname -a
df -h
free -h
exit
```

## 12. Install additional Linux applications
Inside Debian:
```bash
apt update
apt install -y vlc
apt install -y neofetch
```
Package availability depends on Debian release. Replace package names as needed.

## 13. Customize desktop
Open XFCE Settings Manager to change appearance, window manager, wallpaper, display resolution, panel layout, keyboard shortcuts, icons and fonts.
Wallpaper: `/usr/local/share/mraprguild/wallpaper.svg`. Select it manually if automatic application fails.

## 14. Stop desktop
From another native Termux session:
```bash
cd ~/MRAPRGUILD-Linux-OS
bash stop.sh
```

## 15. Update OS and source
```bash
cd ~/MRAPRGUILD-Linux-OS
bash update.sh
git pull origin main
```

## 16. Backup
Stop desktop before backup.
```bash
bash backup.sh
```
Default archive: `mraprguild-backup.tar.gz`. It contains Debian, not the separate JARVIS configuration. Keep backups private.

## 17. Restore
```bash
bash restore.sh mraprguild-backup.tar.gz
```
Type RESTORE when prompted. Restore can replace existing Linux data; keep separate copies of important files.

## 18. Uninstall
```bash
bash uninstall.sh
```
Type DELETE to confirm. This permanently removes the named MRAPRGUILD Debian environment and its internal files.

## 19. Troubleshooting
### Termux:X11 command not found
```bash
pkg install x11-repo -y
pkg install termux-x11-nightly -y
```
### Black screen
```bash
bash stop.sh
bash start.sh x11
```
Try VNC if the problem persists.

### Debian installation failed
```bash
pkg update
pkg upgrade -y
pkg install proot-distro -y
bash install.sh
```

### JARVIS microphone or voice not working
Check Termux:API and microphone permission.
```bash
termux-speech-to-text
termux-tts-speak "Hello, I am Jarvis"
```
### Gemini API errors
Check key, available models, internet and quota.

### Android closes Linux automatically
Disable battery optimization for Termux where supported.
```bash
termux-wake-lock
```
Release when finished:
```bash
termux-wake-unlock
```
Android may still terminate background processes.

## 20. Limitations
This is a rootless Debian environment, not a bootable OS or Android replacement. It downloads packages during installation. GPU acceleration, audio routing, browser compatibility and system services may be limited. Android integration testing remains pending. Existing JARVIS repository is unchanged.

## 21. Developer
**MRAPRGUILD**

- GitHub: https://github.com/Mraprguild
- Project: https://github.com/Mraprguild/MRAPRGUILD-Linux-OS

**Made by MRAPRGUILD — Linux Desktop Experience for Android.**
