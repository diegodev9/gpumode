# Ficha para store.kde.org — v1.5.0

Copiar/pegar en **Edit product** de store.kde.org.

## Datos del producto

- **Título:** GPU Mode
- **Categoría:** Plasma 6 Applets (Add-ons → Plasma Addons → Plasma 6 Applets)
- **Licencia:** GPL-3.0-or-later
- **Versión:** 1.5.0
- **Archivo:** `dist/gpumode-1.5.0.tar.gz`
- **Icono:** `icon.png` (256x256)
- **Capturas:** `screenshots/widget-idle.png` (BAJO / LOW), `screenshots/widget-perf.png` (PERF), `screenshots/widget-max.png` (MÁX / MAX)
- **Web:** https://github.com/diegodev9/gpumode

## Descripción corta (ES)

Cambia el perfil de consumo de la GPU AMD (dedicada o integrada) con botones Bajo/Auto/Max, gráficos de temperatura y tacómetro de frecuencia.

## Short description (EN)

Switch AMD GPU power profiles, dedicated or integrated, with Low/Auto/Max buttons, temperature rings and a clock speedometer.

## Descripción larga (ES)

GPU Mode agrega un widget de Plasma 6 para controlar el perfil de consumo de una GPU AMD (amdgpu) dedicada o integrada, sin abrir una terminal.

Funciones:
- Tres botones rápidos bajo los gráficos: Bajo (25 W), Auto (152 W, valor por defecto de la placa) y Max (197 W), cada uno con su icono.
- Icono por perfil: árbol frondoso (Bajo), árbol con pocas hojas (Eco+), árbol sin hojas (Eco), llama chica (Rendimiento) y llama grande (Máximo).
- Tacómetro de la frecuencia del núcleo, escalado al estado DPM más alto de la placa.
- Gráficos de anillo para la temperatura de GPU y CPU.
- Colores de los anillos configurables por rango (< 50 °C, 50–70 °C, ≥ 70 °C) para GPU y CPU, desde clic derecho → Configurar.
- El modo elegido se guarda y se vuelve a aplicar al iniciar sesión.
- En el panel se muestra solo el icono del modo; al hacer clic abre la vista completa.

También soporta GPU integradas AMD (APU), que no tienen límite de potencia por software: ahí los mismos modos controlan el nivel DPM (`low`, `auto`, `high`). En ese caso el widget no pide permiso ni pide contraseña cuando el nivel ya es escribible, y el menú oculta los vatios.

En el primer inicio, si el widget no puede escribir el límite de potencia, pide el permiso una vez por polkit e instala una regla udev; también se puede repetir desde el menú (clic derecho → Conceder permiso).

Requisitos:
- Plasma 6 y kernel con el driver amdgpu.
- Escritura sobre power1_cap, mediante la regla udev incluida (grupo video) o el helper gpu-mode-set con pkexec.

Sin permiso el widget muestra SIN PERMISO y desactiva los botones en vez de fallar en silencio.

Probado en una Radeon RX 580 (Polaris 10) y en una APU Ryzen 7 680M (Rembrandt) con Debian 13. Funciona en otras GPU amdgpu que expongan power1_cap o power_dpm_force_performance_level.

Textos disponibles en inglés y español (según el idioma del sistema).

Código fuente: https://github.com/diegodev9/gpumode
Licencia: GPL-3.0-or-later

## Long description (EN)

GPU Mode adds a Plasma 6 widget to control the power profile of a dedicated or integrated AMD GPU (amdgpu) without opening a terminal.

Features:
- Three quick buttons under the charts: Low (25 W), Auto (152 W, board default) and Max (197 W), each with its own icon.
- Per-mode icon: leafy tree (Low), sparse tree (Eco+), bare tree (Eco), small flame (Performance) and big flame (Max).
- Speedometer for the GPU core clock, scaled to the card's highest DPM state.
- Donut/ring charts for GPU and CPU temperature.
- Ring colors configurable per range (< 50 °C, 50–70 °C, ≥ 70 °C) for GPU and CPU separately, from the right-click → Configure dialog.
- The selected mode is saved and re-applied at login.
- In a panel the applet collapses to the mode icon; clicking it opens the full view.

AMD integrated GPUs (APUs) are supported too. They have no software power cap, so the same modes drive the DPM performance level (`low`, `auto`, `high`). The widget does not ask for permission or spawn pkexec when that level is already writable, and the menu hides the wattage labels.

On first run, if the widget cannot write the power cap, it asks once for the permission through polkit and installs a udev rule. It can be retried from the right-click menu (Grant permission).

Requirements:
- Plasma 6 and a kernel with the amdgpu driver.
- Write access to power1_cap, either through the included udev rule (video group) or the gpu-mode-set helper via pkexec.

Without permission the widget shows NO PERMISSION and disables the buttons instead of failing silently.

Tested on a Radeon RX 580 (Polaris 10) and on a Ryzen 7 680M APU (Rembrandt) with Debian 13. Works on other amdgpu cards that expose power1_cap or power_dpm_force_performance_level.

Strings are available in English and Spanish (system language).

Source: https://github.com/diegodev9/gpumode
License: GPL-3.0-or-later

## Changelog 1.5.0 (EN)

- Support for AMD integrated GPUs: without power1_cap the modes drive the DPM performance level (low/auto/high).
- The permission prompt and pkexec are no longer triggered when the DPM level is writable.
- Integrated GPUs show AUTO in the title and hide wattage labels in the menu.
- Dedicated GPU path (power1_cap) is unchanged.

## Changelog 1.4.0 (EN)

- Idle mode is titled LOW (BAJO in Spanish) and uses the leafy tree icon.
- All UI strings now use English msgids with a Spanish translation shipped in the package.
- Low/Auto/Max quick buttons under the charts.
- First-run permission prompt (udev rule through polkit); retry from the menu.
- Compact representation for panels and clearer states when data or permissions are missing.

## Changelog 1.5.0 (ES)

- Soporte para GPU integradas AMD: sin power1_cap, los modos controlan el nivel DPM (low/auto/high).
- Ya no aparece el aviso de permiso ni se lanza pkexec cuando el nivel DPM es escribible.
- En iGPU el título muestra AUTO y el menú oculta los vatios.
- El camino de GPU dedicada (power1_cap) no cambia.

## Changelog 1.4.0 (ES)

- El modo Idle pasa a llamarse LOW (BAJO en español) y usa el icono del árbol frondoso.
- Todos los textos usan msgid en inglés, con traducción al español incluida en el paquete.
- Botones rápidos Bajo/Auto/Max bajo los gráficos.
- Permiso automático en el primer inicio (regla udev por polkit); reintento desde el menú.
- Representación compacta para el panel y estados claros cuando faltan datos o permisos.

## Etiquetas sugeridas

plasma6, applet, amd, amdgpu, gpu, power, temperature, overclock,
eco, radeon, polaris, apu, igpu, ryzen, widget
