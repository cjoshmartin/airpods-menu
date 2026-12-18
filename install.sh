#!/bin/bash
# Install the AirPods menu, or update it after changing something in this folder.
#
#   ./install.sh               install or update
#   ./install.sh --check       list installed files that differ from this folder; changes nothing
#   ./install.sh --files-only  copy the files, but leave services and the bar alone
set -euo pipefail
case "${1:-}" in
  "") MODE=install ;; --check) MODE=check ;; --files-only) MODE=files ;;
  *) sed -n '2,6s/^# \{0,1\}//p' "$0"; exit 2 ;;
esac

PLUGIN="josh.pods"
WIREPLUMBER=wireplumber/wireplumber.conf.d/airpods-stem-controls.conf
cd "$(dirname "$(readlink -f "$0")")"
CONFIG="$HOME/.config"
changed=0

# Copy one file into place, only if it differs. With --check, just say so.
put() { # source destination mode
  cmp -s "$1" "$2" && return 0
  changed=1
  if [[ $MODE == check ]]; then echo "differs: ${2/#$HOME/\~}"; return 0; fi
  install -D -m "$3" "$1" "$2"
  echo "installed: ${2/#$HOME/\~}"
}

need() { command -v "$1" >/dev/null || missing+=("$2"); }

sound=0
cmp -s wireplumber/airpods-stem-controls.conf "$CONFIG/$WIREPLUMBER" || sound=1

for f in bin/*; do put "$f" "$HOME/.local/bin/${f##*/}" 755; done
for f in plugin/*; do put "$f" "$CONFIG/omarchy/plugins/$PLUGIN/${f##*/}" 644; done
for f in systemd/*; do put "$f" "$CONFIG/systemd/user/${f##*/}" 644; done
put wireplumber/airpods-stem-controls.conf "$CONFIG/$WIREPLUMBER" 644

[[ $MODE == check ]] && { ((changed)) || echo "Everything installed matches this folder."; exit 0; }
[[ $MODE == files ]] && exit 0

missing=()
need pods pods; need bluetoothctl bluez-utils; need pactl libpulse
/usr/bin/python3 -I -c 'import gi' 2>/dev/null || missing+=(python-gobject)
if ((${#missing[@]})); then
  echo "Install these first, then run this again: omarchy pkg add ${missing[*]}" >&2
  exit 1
fi
if systemctl --user is-enabled --quiet mpris-proxy.service 2>/dev/null; then
  echo "Note: mpris-proxy is on and conflicts with skipping songs from the AirPods."
  echo "Turn it off with: systemctl --user disable --now mpris-proxy"
fi

systemctl --user daemon-reload
systemctl --user enable --now airpods-follow.service airpods-presses.service
((changed)) && systemctl --user restart airpods-follow.service airpods-presses.service
if ((sound)); then
  systemctl --user restart wireplumber.service
  echo "Reconnect the AirPods once, so skipping songs starts working."
fi
omarchy bar put "$PLUGIN" --section right
((changed)) && omarchy restart shell
echo "The AirPods menu is installed."
