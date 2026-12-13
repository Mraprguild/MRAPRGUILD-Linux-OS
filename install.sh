#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${PREFIX:?Run inside Termux}"
pkg update
pkg install -y proot-distro python termux-api git nano
pkg install -y x11-repo
pkg install -y termux-x11-nightly || echo 'X11 unavailable; use VNC.'
if ! proot-distro login mraprguild -- true >/dev/null 2>&1; then
 proot-distro install --override-alias mraprguild debian
fi
proot-distro login mraprguild --bind "$PWD:/opt/mraprguild" -- bash /opt/mraprguild/desktop/setup.sh
[ -f jarvis/.env ] || (umask 077; cp jarvis/.env.example jarvis/.env)
mkdir -p "$HOME/.local/bin"
ROOT="$PWD"
for cmd in start stop update jarvis; do
 printf '#!/usr/bin/env bash\nexec bash %q "$@"\n' "$ROOT/$cmd.sh" > "$HOME/.local/bin/mraprguild-$cmd"
 chmod +x "$HOME/.local/bin/mraprguild-$cmd"
done
echo 'Ready: bash start.sh x11 or bash start.sh vnc'
