# WinRice

**Terminal de Windows con estética de escritorio Linux.**

![Platform](https://img.shields.io/badge/Platform-Windows-0078D6?logo=windows&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-7-5391FE?logo=powershell&logoColor=white)
![Fastfetch](https://img.shields.io/badge/Fastfetch-panel-4E9A06)
![Oh My Posh](https://img.shields.io/badge/Oh%20My%20Posh-clean--detailed-8A2BE2)
[![License: MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)

Configuración personal para darle a la terminal de Windows una estética inspirada en los escritorios Linux, sin dejar de usar Windows.

Al abrir PowerShell aparece un panel con la información importante del equipo junto a un logo, seguido de un prompt con iconos. El panel vuelve a mostrarse cada vez que limpias la terminal.

> **Proyecto open source.** Puedes usar esta configuración tal cual, modificarla a tu gusto y compartirla.

## Tabla de contenidos

- [Vista de ejemplo](#vista-de-ejemplo)
- [Características](#características)
- [Estructura](#estructura)
- [Requisitos](#requisitos)
- [Instalación](#instalación)
- [Problemas frecuentes](#problemas-frecuentes)
- [Privacidad](#privacidad)
- [Contribuir](#contribuir)
- [Licencia](#licencia)
- [Créditos](#créditos)

## Vista de ejemplo

Los datos son inventados. El logo, los iconos y los colores solo se ven en la terminal.

```text
usuario en MI-PC

╭─ SOFTWARE ─────────────────────────────────────────────╮
│    OS       Windows 11 Pro x86_64                      │
│    Shell    PowerShell 7.x                             │
│    Activo   1d 4h 20m                                  │
│    IP local 192.0.2.10/24 Wi-Fi                        │
╰────────────────────────────────────────────────────────╯
╭─ HARDWARE ─────────────────────────────────────────────╮
│    CPU      Procesador de ejemplo 8C/16T · 4.50 GHz    │
│    GPU      Tarjeta de ejemplo 8.00 GiB                │
│    RAM      ━━━━━━──────  50% 8.00 GiB / 16.00 GiB     │
│    Disco C  ━━━─────────  25% 125.00 GiB / 500.00 GiB  │
╰────────────────────────────────────────────────────────╯

 [Windows]  [pwsh]  [MEM: 50% | 8/16GB]  [0ms]
╭─ ♥ 10:30 | ~ → proyectos → mi-app
╰─
```

## Características

- **Panel del sistema:** dos cajas, software y hardware, solo con los datos útiles.
- **Barras de uso:** la RAM y cada disco cambian de verde a amarillo y rojo según se llenan.
- **Prompt informativo:** memoria, duración del último comando, hora, ruta y estado de Git.
- **Panel siempre visible:** `cls`, `clear` y `Ctrl+L` limpian la terminal y lo vuelven a mostrar.
- **Iconos en los listados:** archivos y carpetas con su icono, mediante Terminal-Icons.
- **Sugerencias:** PSReadLine propone comandos de tu historial mientras escribes.

## Estructura

```text
WinRice/
├── fastfetch/
│   ├── config.jsonc               # Diseño, colores y datos del panel
│   ├── logo.txt                   # Logo que aparece a la izquierda
│   └── README.md
├── oh-my-posh/
│   ├── clean-detailed.omp.json    # Tema del prompt
│   └── README.md
├── powershell/
│   ├── Microsoft.PowerShell_profile.ps1   # Perfil que carga y conecta todo
│   └── README.md
├── LICENSE
└── README.md
```

| Carpeta                    | Para qué sirve                  |
| -------------------------- | ------------------------------- |
| [`fastfetch`](fastfetch)   | Diseño del panel y logo         |
| [`oh-my-posh`](oh-my-posh) | Tema del prompt                 |
| [`powershell`](powershell) | Perfil que carga y conecta todo |

Cada carpeta tiene su propio README con los detalles y las opciones de personalización.

## Requisitos

- Windows 10 u 11 con [Windows Terminal](https://github.com/microsoft/terminal)
- [PowerShell 7](https://github.com/PowerShell/PowerShell)
- [Fastfetch](https://github.com/fastfetch-cli/fastfetch)
- [Oh My Posh](https://ohmyposh.dev/)
- Una [Nerd Font](https://www.nerdfonts.com/), por ejemplo FiraCode Nerd Font
- Terminal-Icons (opcional)
- Una ventana de al menos 121 columnas para que las cajas no se descuadren

## Instalación

### 1. Instalar las herramientas

```powershell
winget install Microsoft.PowerShell
winget install Fastfetch-cli.Fastfetch
winget install JanDeDobbeleer.OhMyPosh
```

Abre una ventana nueva de PowerShell 7 y continúa:

```powershell
Install-Module Terminal-Icons -Scope CurrentUser
oh-my-posh font install FiraCode
```

Después elige la fuente en Windows Terminal: **Configuración → Valores predeterminados → Apariencia → Tipo de fuente**.

### 2. Guardar una copia de lo que ya tengas

El siguiente paso reemplaza tu configuración de Fastfetch y tu perfil de PowerShell.

```powershell
if (Test-Path $PROFILE) { Copy-Item $PROFILE "$PROFILE.bak" }
if (Test-Path "$env:APPDATA\fastfetch\config.jsonc") { Copy-Item "$env:APPDATA\fastfetch\config.jsonc" "$env:APPDATA\fastfetch\config.backup.jsonc" }
```

### 3. Copiar la configuración

Desde la carpeta principal del proyecto:

```powershell
New-Item -ItemType Directory -Force "$env:APPDATA\fastfetch", "$env:APPDATA\oh-my-posh", (Split-Path $PROFILE)
Copy-Item fastfetch\config.jsonc, fastfetch\logo.txt "$env:APPDATA\fastfetch" -Force
Copy-Item oh-my-posh\clean-detailed.omp.json "$env:APPDATA\oh-my-posh" -Force
Copy-Item powershell\Microsoft.PowerShell_profile.ps1 $PROFILE -Force
```

Abre una pestaña nueva para ver el resultado.

### 4. Ajustar los discos

El panel trae las unidades `C:`, `D:` y `E:`. Edita `config.jsonc` para dejar solo las que tengas, como explica el [README de Fastfetch](fastfetch/README.md#discos).

## Problemas frecuentes

| Problema                                   | Solución                                                                             |
| ------------------------------------------ | ------------------------------------------------------------------------------------ |
| Se ven cuadros en lugar de iconos          | Elige una Nerd Font en Windows Terminal                                              |
| El borde derecho de las cajas se descuadra | Amplía la ventana a 121 columnas o más                                               |
| El borde se descuadra con otro logo        | Ajusta la [columna del borde](fastfetch/README.md#otro-logo)                         |
| Aparecen mensajes antes del panel          | [Oculta los mensajes de inicio](powershell/README.md#ocultar-los-mensajes-de-inicio) |

## Privacidad

Este repositorio no incluye datos personales. El panel sí muestra tu usuario, el nombre del equipo y tu IP local cuando lo ejecutas, así que revisa las capturas antes de compartirlas.

## Contribuir

Las mejoras son bienvenidas:

- **Ideas o errores:** abre un _issue_ y cuenta qué pasa o qué te gustaría cambiar.
- **Cambios:** haz un _fork_, crea una rama y envía un _pull request_.

Antes de enviar archivos o capturas, comprueba que no incluyan tu usuario, el nombre de tu equipo ni tu IP.

## Licencia

Este proyecto se distribuye con la [licencia MIT](LICENSE). Puedes usarlo, copiarlo, modificarlo y compartirlo, también con fines comerciales, siempre que conserves el aviso de licencia. Se ofrece sin garantía.

Las herramientas mencionadas en los créditos tienen sus propias licencias.

## Créditos

Hecho con [Fastfetch](https://github.com/fastfetch-cli/fastfetch), [Oh My Posh](https://ohmyposh.dev/), [Terminal-Icons](https://github.com/devblackops/Terminal-Icons) y [PSReadLine](https://github.com/PowerShell/PSReadLine).
