# Ficha para store.kde.org

## Datos del producto

- **Título:** GPU Mode
- **Categoría:** Plasma 6 Applets (o System)
- **Licencia:** GPL-3.0-or-later
- **Versión:** 1.3.0
- **Archivo:** `dist/gpumode-1.3.0.tar.gz`
- **Icono:** `icon.png` (256x256)
- **Capturas:** `screenshots/widget-idle.png`, `screenshots/widget-perf.png`

## Descripción corta (ES)

Cambia el perfil de consumo de la GPU AMD con botones Bajo/Auto/Max, gráficos de temperatura, tacómetro y colores configurables.

## Descripción corta (EN)

Switch AMD GPU power profiles with low/auto/max buttons, temperature rings, a clock speedometer and configurable colors.

## Descripción larga (ES)

GPU Mode agrega un widget de Plasma 6 para manejar el límite de potencia de una GPU AMD (amdgpu) sin abrir una terminal. Muestra el modo activo con un icono por perfil, un tacómetro con la frecuencia del núcleo, el consumo de la placa y dos anillos de temperatura para GPU y CPU. Los colores de los anillos se configuran por rango (< 50 °C, 50–70 °C, ≥ 70 °C) con clic derecho → Configurar.

Incluye cinco modos: eco (90 W), eco+ (38 W), idle (25 W), rendimiento (152 W) y máximo (197 W). En el primer inicio, si el widget no puede escribir el límite de potencia, pide el permiso una vez por polkit y instala la regla udev; también se puede repetir desde el menú (clic derecho → Conceder permiso).

Requisitos:
- Plasma 6 y kernel con el driver amdgpu.
- Permiso de escritura sobre power1_cap, mediante la regla udev incluida (grupo video) o el helper gpu-mode-set con pkexec.

Probado en una Radeon RX 580 (Polaris 10) sobre Debian 13. También funciona en otras GPU amdgpu que expongan power1_cap en hwmon.

## Descripción larga (EN)

GPU Mode adds a Plasma 6 widget to control the power limit of an AMD GPU (amdgpu) without opening a terminal. It shows the active mode with a per-profile icon, a speedometer for the core clock, the board power and two temperature rings for GPU and CPU. Ring colors are configurable per range (< 50 °C, 50–70 °C, ≥ 70 °C) from the right-click → Configure dialog.

Five modes are included: eco (90 W), eco+ (38 W), idle (25 W), performance (152 W) and max (197 W). The choice is saved and re-applied at login.

Requirements:
- Plasma 6 and a kernel with the amdgpu driver.
- Write access to power1_cap, either through the included udev rule (video group) or the gpu-mode-set helper via pkexec.

Tested on a Radeon RX 580 (Polaris 10) with Debian 13. Works on other amdgpu cards that expose power1_cap in hwmon.
