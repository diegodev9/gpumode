#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# gpumode-grant.sh - install the udev rule that gives the "video" group write
# access to the AMD GPU power cap. Run through pkexec from the applet menu.
set -e

RULE=/etc/udev/rules.d/99-gpumode.rules

[ "$(id -u)" -eq 0 ] || { echo "must run as root" >&2; exit 1; }

cat > "$RULE" <<'EOF'
# Installed by the GPU Mode Plasma applet.
ACTION=="add|change", SUBSYSTEM=="hwmon", ATTR{name}=="amdgpu", RUN+="/bin/sh -c 'chgrp video /sys%p/power1_cap && chmod 0660 /sys%p/power1_cap'"
ACTION=="add|change", SUBSYSTEM=="pci", DRIVERS=="amdgpu", ATTR{class}=="0x030000", RUN+="/bin/sh -c 'chgrp video /sys%p/power_dpm_force_performance_level && chmod 0660 /sys%p/power_dpm_force_performance_level'"
EOF

# Make sure the asking user is in the video group, otherwise the rule is useless.
if [ -n "$PKEXEC_UID" ]; then
    user=$(getent passwd "$PKEXEC_UID" | cut -d: -f1)
    if [ -n "$user" ] && ! id -nG "$user" | tr ' ' '\n' | grep -qx video; then
        usermod -aG video "$user"
        echo "added $user to group video (log out and back in)"
    fi
fi

udevadm control --reload-rules
udevadm trigger --subsystem-match=hwmon
udevadm trigger --subsystem-match=pci

# Apply now, not only at next boot.
for h in /sys/class/hwmon/hwmon*; do
    [ "$(cat "$h/name" 2>/dev/null)" = "amdgpu" ] || continue
    [ -e "$h/power1_cap" ] || continue
    chgrp video "$h/power1_cap"
    chmod 0660 "$h/power1_cap"
done
for d in /sys/class/drm/card*/device; do
    f=$d/power_dpm_force_performance_level
    [ -e "$f" ] || continue
    chgrp video "$f"
    chmod 0660 "$f"
done

echo "installed $RULE"
