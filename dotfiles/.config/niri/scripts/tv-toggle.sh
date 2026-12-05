#!/usr/bin/env bash
# Schaltet den LG TV (HDMI-A-1) ein oder aus.
#
# Der TV ist in der niri-Config standardmäßig aus (output "HDMI-A-1"
# { off }). niri sendet dann auch beim Anstecken kein Bild. Dieses
# Script schaltet ihn per IPC temporär an bzw. wieder aus.
#
# Beim Einschalten bleiben mode/scale/position aus der Config erhalten
# (niri msg output ... on setzt nur das off-Flag zurück).
set -euo pipefail

OUT="HDMI-A-1"

outputs=$(niri msg -j outputs)

if ! jq -e --arg o "$OUT" 'has($o)' <<<"$outputs" >/dev/null; then
    notify-send -a "niri" "TV" "$OUT ist nicht angeschlossen"
    exit 0
fi

# current_mode == null bedeutet: Output ist deaktiviert.
if jq -e --arg o "$OUT" '.[$o].current_mode != null' <<<"$outputs" >/dev/null; then
    niri msg output "$OUT" off
    notify-send -a "niri" "TV" "aus"
else
    niri msg output "$OUT" on
    notify-send -a "niri" "TV" "an"
fi
