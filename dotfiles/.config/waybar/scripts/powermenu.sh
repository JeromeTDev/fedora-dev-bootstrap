#!/usr/bin/env bash
set -euo pipefail

# Icons grün Everforest #a7c080 links wie bei microphone/bluetooth/network
labels=("Lock" "Suspend" "Logout" "Reboot" "Shutdown")
icons=(
  "$HOME/.config/rofi/icons/power-lock-green.svg"
  "$HOME/.config/rofi/icons/power-suspend-green.svg"
  "$HOME/.config/rofi/icons/power-logout-green.svg"
  "$HOME/.config/rofi/icons/power-reboot-green.svg"
  "$HOME/.config/rofi/icons/power-shutdown-green.svg"
)

# Breite dynamisch an Textlänge (max 8 chars, daher klein, aber mit Icon + Padding)
maxlen=0
for l in "${labels[@]}"; do
  ((${#l} > maxlen)) && maxlen=${#l}
done
em_width=$(awk -v m="$maxlen" 'BEGIN{ w=m*0.48+6; if(w<12) w=12; if(w>28) w=28; printf "%.0f", w }')

choice_idx=$(for i in "${!labels[@]}"; do
  printf '%s\0icon\x1f%s\n' "${labels[$i]}" "${icons[$i]}"
done | rofi -dmenu -i -format i -config ~/.config/rofi/everforest.rasi -theme-str "window {width: ${em_width}em;}" -p "Power") || exit
[[ -z "$choice_idx" ]] && exit
[[ "$choice_idx" =~ ^[0-9]+$ ]] || exit

choice="${labels[$choice_idx]}"

confirm() {
  local prompt="$1"
  local ans
  ans=$(printf "Nein\nJa" | rofi -dmenu -i -config ~/.config/rofi/everforest.rasi -theme-str "window {width: 18em;}" -p "$prompt") || return 1
  [[ "$ans" == "Ja" ]]
}

# Browser sauber beenden. Ohne das sterben sie beim Reboot per SIGKILL
# (logind KillUserProcesses=no) und schreiben ihren Session-Zustand nicht mehr.
quit_browsers() {
  local pattern='^(brave|helium|chrome|chromium|firefox|firefox-bin)$'

  pgrep -x "$pattern" >/dev/null 2>&1 || return 0
  pkill -TERM -x "$pattern" 2>/dev/null || true

  for _ in $(seq 100); do
    pgrep -x "$pattern" >/dev/null 2>&1 || return 0
    sleep 0.1
  done

  pkill -KILL -x "$pattern" 2>/dev/null || true
}

case "$choice" in
Lock)
  swaylock
  ;;
Suspend)
  systemctl suspend
  ;;
Logout)
  quit_browsers
  if [[ -n "${NIRI_SOCKET:-}" ]]; then
    niri msg action quit --skip-confirmation
  else
    swaymsg exit
  fi
  ;;
Reboot)
  quit_browsers
  systemctl reboot
  ;;
Shutdown)
  quit_browsers
  systemctl poweroff
  ;;
esac
