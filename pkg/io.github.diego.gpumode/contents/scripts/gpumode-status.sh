#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# gpumode-status.sh - read-only status source for the GPU Mode applet.
# Prints key=value lines. Never writes anything.

hwmon_by_name() {
    for h in /sys/class/hwmon/hwmon*; do
        [ -r "$h/name" ] || continue
        [ "$(cat "$h/name" 2>/dev/null)" = "$1" ] && { printf '%s\n' "$h"; return 0; }
    done
    return 1
}

cpu_temp_raw() {
    for h in /sys/class/hwmon/hwmon*; do
        [ -r "$h/name" ] || continue
        case "$(cat "$h/name" 2>/dev/null)" in
            k10temp|coretemp) cat "$h/temp1_input" 2>/dev/null; return 0 ;;
        esac
    done
    return 1
}

cfg="${XDG_CONFIG_HOME:-$HOME/.config}/gpumode/mode"

mode=""
[ -r "$cfg" ] && mode=$(tr -d '[:space:]' < "$cfg")
if [ -z "$mode" ] && [ -r /etc/gpu-mode.conf ]; then
    # Compatibility with the system-wide helper install.
    mode=$(tr -d '[:space:]' < /etc/gpu-mode.conf)
fi
[ -n "$mode" ] || mode="unknown"

HM=$(hwmon_by_name amdgpu) || {
    echo "mode=$mode"
    echo "available=0"
    echo "control=none"
    exit 0
}

DEV=$HM/device
[ -d "$DEV" ] || DEV=$(dirname "$HM")
LEVEL=$DEV/power_dpm_force_performance_level

sclk=$(awk '/\*/ { gsub(/[Mm][Hh]z/, "", $2); print $2; exit }' "$DEV/pp_dpm_sclk" 2>/dev/null)
sclkmax=$(awk '{ gsub(/[Mm][Hh]z/, "", $2); v = $2 + 0; if (v > m) m = v } END { print m + 0 }' "$DEV/pp_dpm_sclk" 2>/dev/null)
mclk=$(awk '/\*/ { gsub(/[Mm][Hh]z/, "", $2); print $2; exit }' "$DEV/pp_dpm_mclk" 2>/dev/null)
pwr=$(cut -d' ' -f1 "$HM/power1_input" 2>/dev/null)
temp=$(cut -d' ' -f1 "$HM/temp1_input" 2>/dev/null)
cap=$(cut -d' ' -f1 "$HM/power1_cap" 2>/dev/null)
cpu=$(cpu_temp_raw)

# Discrete GPUs expose power1_cap. Integrated ones do not: there the only
# knob is the DPM performance level, so use that instead of pretending the
# user has no permission.
control=none
writable=0
if [ -e "$HM/power1_cap" ]; then
    control=cap
    [ -w "$HM/power1_cap" ] && writable=1
elif [ -w "$LEVEL" ]; then
    control=level
    writable=1
fi

# Older builds wrote the raw level (low/auto/high) into the mode file.
# Translate it so the UI still highlights the right button.
if [ "$control" = "level" ]; then
    case "$mode" in
        idle|eco|eco2|perf|max) ;;
        *)
            case "$(cat "$LEVEL" 2>/dev/null)" in
                low)  mode=idle ;;
                high) mode=max ;;
                *)    mode=perf ;;
            esac
            ;;
    esac
fi

helper=$(command -v gpu-mode-set 2>/dev/null)

echo "mode=$mode"
echo "available=1"
echo "sclk=${sclk:--}"
[ "${sclkmax:-0}" -gt 0 ] && echo "sclkmax=$sclkmax" || echo "sclkmax=1450"
echo "mclk=${mclk:--}"
[ -n "$pwr" ] && echo "pwr=$((pwr / 1000000))" || echo "pwr=-"
[ -n "$temp" ] && echo "temp=$((temp / 1000))" || echo "temp=-"
[ -n "$cap" ] && echo "cap=$((cap / 1000000))" || echo "cap=-"
[ -n "$cpu" ] && echo "cputemp=$((cpu / 1000))" || echo "cputemp=-"
echo "writable=$writable"
echo "control=$control"
echo "helper=$helper"
