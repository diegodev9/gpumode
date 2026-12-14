# GPU Mode — Plasma 6 applet

Switch the power profile of an AMD GPU (dedicated or integrated) from the
desktop. Shows the current mode
with a per-mode icon, a speedometer for the core clock, the board power and two
temperature rings for GPU and CPU.

Built for Polaris/amdgpu cards (tested on an RX 580), but works on any amdgpu
card that exposes `power1_cap` in hwmon.

On AMD integrated GPUs (APUs), which have no `power1_cap`, the same five modes
map onto the DPM performance level (`power_dpm_force_performance_level`):
idle/eco/eco+ → `low`, perf → `auto`, max → `high`. Tested on a Ryzen 7 680M
(Rembrandt).

## Modes

| Mode | Dedicated GPU | Integrated GPU (APU) |
|------|---------------|-------------------------|
| eco  | 90 W  | DPM level `low` |
| eco2 | 38 W, core clock 300–500 MHz | DPM level `low` |
| idle | 25 W, core clock 300 MHz | DPM level `low` |
| perf | 152 W, board default | DPM level `auto` |
| max  | 197 W, VBIOS limit | DPM level `high` |

## Requirements

- Plasma 6 (KDE Frameworks 6)
- `amdgpu` kernel driver
- Dedicated GPU: write access to `power1_cap`, either the udev rule below or the
  optional `gpu-mode-set` root helper
- Integrated GPU: write access to `power_dpm_force_performance_level` (the same
  udev rule grants it to the `video` group)

## Install

1. Plasma → right click on desktop/panel → **Add Widgets** → **Get New
   Widgets** → search "GPU Mode" (after it is published), or install the
   tarball with **Install Widget From Local File**.
2. Grant write access, one of:

   **First run:** if the widget cannot write the power cap, it asks once for
   the permission through polkit (pkexec). Accepting installs the udev rule and
   adds you to the `video` group if needed. Retry later from the right-click
   menu with **Conceder permiso (root)…**.

   **Option A (manual, no helper):**
   ```sh
   sudo sh system/install-udev.sh
   ```
   This installs `/etc/udev/rules.d/99-gpumode.rules` and gives the `video`
   group write access to the power cap. Log out and back in if your user was
   not in `video` before.

   **Option B (root helper):** install a `gpu-mode-set` binary in `PATH` that
   accepts a mode name. The applet will call it with `pkexec`.

3. Click the widget and pick a mode. The selection is saved in
   `~/.config/gpumode/mode` and re-applied at login.

## Features

- Quick mode buttons under the charts: **Low / Bajo** (idle, 25 W), **Auto**
  (performance, board default 152 W) and **Max** (197 W), each with its own
  icon and highlighted while active. On an integrated GPU the title shows
  `AUTO` instead of `PERF` and the menu hides the wattage labels.
- Pie/ring charts for GPU and CPU temperature.
- Per-mode icon: leafy tree (Low/idle), sparse tree (eco+), bare tree (eco),
  small flame (performance), big flame (max).
- Configurable ring colors for cold, warm and hot temperatures, per sensor:
  right click the widget -> **Configure GPU Mode…**
- Colors switch at 50 °C and 70 °C.
- Speedometer needle scales with the highest DPM clock reported by the GPU.
- In a panel the applet collapses to the current mode icon; clicking it opens
  the full view.

## Controls

| Control | Mode | Power cap |
|---------|------|-----------|
| click **Low / Bajo** | idle | 25 W |
| click **Auto** | perf | 152 W |
| click **Max** | max | 197 W |
| right click → menu | eco, eco+, idle, perf, max | 90 / 38 / 25 / 152 / 197 W |
| right click → Configure | ring colors | — |
| right click → Conceder permiso | udev rule via pkexec | — |

| Mode | Dedicated GPU (power cap) | Integrated GPU (DPM level) |
|------|---------------------------|----------------------------|
| Low / Bajo | 25 W | `low` |
| Auto | 152 W | `auto` |
| Max | 197 W | `high` |

The three buttons only cover the common cases; the full list stays in the
right-click menu. The persisted mode is re-applied at login.

## Screenshots

![idle](screenshots/widget-idle.png)
![perf](screenshots/widget-perf.png)

## Languages

Source strings are English; Spanish translation ships in `po/es.po` and is
compiled into `contents/locale/es/`. Add more languages by dropping a `.po`
file into `po/` and rebuilding.

## Notes

- Without udev permissions nor helper the widget shows `SIN PERMISO` and the
  menu entries are disabled. Integrated GPUs never show the permission prompt
  when the DPM level is writable, because there is no `power1_cap` to install.
- Integrated GPUs have no software power cap; the platform/firmware fixes it.
- Reboots reset `power1_cap`; the applet re-applies the saved mode when
  Plasma starts.
- Power readings come from `power1_input`, which on some boards is smoothed
  and does not track short spikes.

## Changelog

### 1.5.0

- AMD integrated GPUs (APUs) are supported: without `power1_cap` the widget
  drives `power_dpm_force_performance_level`.
- The permission prompt and `pkexec` no longer trigger when the DPM level is
  writable, because there is nothing to install in that case.
- On an APU the title reads `AUTO` for the perf mode and the menu hides the
  wattage labels.
- Legacy `low`/`auto`/`high` values in `~/.config/gpumode/mode` are translated
  to the canonical modes.
- The dedicated-GPU path (`power1_cap`) is unchanged.

### 1.4.0

- The idle mode is titled LOW and uses the leafy tree icon.
- English source strings with a Spanish translation shipped in the package.
- Low/Auto/Max buttons under the charts, first-run permission prompt and a
  compact panel representation.

## Uninstall

```sh
rm /etc/udev/rules.d/99-gpumode.rules
rm -rf ~/.config/gpumode
```

and remove the widget from Plasma.

## License

GPL-3.0-or-later. See `COPYING`.
