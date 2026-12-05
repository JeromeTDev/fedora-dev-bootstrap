#!/bin/sh
# Nicht-interaktive Session-Aktionen für Ashells Power-Menü.
# Beendet Browser vorher sauber, damit sie ihren Session-Zustand schreiben.
set -eu

quit_browsers() {
  pattern='^(brave|helium|chrome|chromium|firefox|firefox-bin)$'

  pgrep -x "$pattern" >/dev/null 2>&1 || return 0
  pkill -TERM -x "$pattern" 2>/dev/null || true

  i=0
  while [ "$i" -lt 100 ]; do
    pgrep -x "$pattern" >/dev/null 2>&1 || return 0
    sleep 0.1
    i=$((i + 1))
  done

  pkill -KILL -x "$pattern" 2>/dev/null || true
}

case "${1:-}" in
  logout)
    quit_browsers
    niri msg action quit --skip-confirmation
    ;;
  reboot)
    quit_browsers
    systemctl reboot
    ;;
  poweroff|shutdown)
    quit_browsers
    systemctl poweroff
    ;;
  *)
    echo "usage: $0 logout|reboot|poweroff" >&2
    exit 2
    ;;
esac
