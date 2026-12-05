#!/usr/bin/env bash
# Schaltet den LG TV (HDMI-A-1) zwischen Desktop- und Gaming-Modus um.
#
#   Desktop: 3840x2160@60, scale 2  -> logisch 1920x1080, scharf
#   Gaming:  1920x1080@120, scale 1 -> logisch 1920x1080, 120 Hz
#
# Beide Modi sind logisch 1920 breit, deshalb bleibt die Position
# immer x=-1920: der TV klebt bündig links an DP-2 (x=0).
#
# Die Aenderungen sind nur temporaer (niri msg), nicht in der Config.
# Ein "niri msg action load-config-file" setzt wieder den Config-Zustand.
set -euo pipefail

OUT="HDMI-A-1"

if ! niri msg -j outputs | jq -e --arg o "$OUT" 'has($o)' >/dev/null; then
    notify-send -a "niri" "TV-Modus" "$OUT ist nicht angeschlossen"
    exit 0
fi

# Der TV ist per Config standardmäßig aus (output ... { off }). Für den
# Gaming-Modus zuerst einschalten und warten, bis niri den Output wirklich
# aktiviert hat: die IPC-Antwort kommt vor dem eigentlichen Reload.
if niri msg -j outputs | jq -e --arg o "$OUT" '.[$o].current_mode == null' >/dev/null; then
    niri msg output "$OUT" on
    for _ in $(seq 1 50); do
        if niri msg -j outputs | jq -e --arg o "$OUT" '.[$o].current_mode != null' >/dev/null; then
            break
        fi
        sleep 0.1
    done
fi

# Breite des aktuell aktiven Modus (4K oder 1080p).
width=$(niri msg -j outputs |
    jq -r --arg o "$OUT" '.[$o] as $m | $m.modes[$m.current_mode].width')

if [ -z "$width" ] || [ "$width" = "null" ]; then
    notify-send -a "niri" "TV-Modus" "$OUT konnte nicht aktiviert werden"
    exit 1
fi

if [ "$width" -ge 3840 ]; then
    # 4K -> Gaming
    niri msg output "$OUT" mode 1920x1080@120
    niri msg output "$OUT" scale 1
    niri msg output "$OUT" position set -- -1920 0
    notify-send -a "niri" "TV-Modus" "Gaming: 1920x1080 @ 120 Hz"
else
    # 1080p -> Desktop
    niri msg output "$OUT" mode 3840x2160@60
    niri msg output "$OUT" scale 2
    niri msg output "$OUT" position set -- -1920 0
    notify-send -a "niri" "TV-Modus" "Desktop: 3840x2160 @ 60 Hz (scale 2)"
fi
