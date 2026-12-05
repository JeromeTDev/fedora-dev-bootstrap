function ai-vram --wraps='watch -n 1 "cat /sys/class/drm/card*/device/mem_info_vram_used | numfmt --to=iec --format=%.2f"' --description 'alias ai-vram watch -n 1 "cat /sys/class/drm/card*/device/mem_info_vram_used | numfmt --to=iec --format=%.2f"'
    watch -n 1 "cat /sys/class/drm/card*/device/mem_info_vram_used | numfmt --to=iec --format=%.2f" $argv
end
