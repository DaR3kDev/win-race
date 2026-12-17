# Fastfetch

Panel de información del sistema para Windows, con dos cajas cerradas (software y hardware), barras de uso y un logo en caracteres braille.

## Ejemplo

Los datos son inventados. Los iconos y colores solo se ven en la terminal.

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
│    Disco D  ━━━━━━━━━───  75% 750.00 GiB / 1000.00 GiB │
╰────────────────────────────────────────────────────────╯
```

## Archivos

| Archivo        | Contenido                         |
| -------------- | --------------------------------- |
| `config.jsonc` | Diseño, colores y datos del panel |
| `logo.txt`     | Logo que aparece a la izquierda   |

## Requisitos

- [Fastfetch](https://github.com/fastfetch-cli/fastfetch)
- Una [Nerd Font](https://www.nerdfonts.com/) configurada en la terminal
- Una ventana de al menos 121 columnas

```powershell
winget install Fastfetch-cli.Fastfetch
```

## Instalación

Desde esta carpeta. Si ya tienes una configuración, guarda una copia antes, porque estos comandos la reemplazan.

```powershell
New-Item -ItemType Directory -Force "$env:APPDATA\fastfetch"
Copy-Item config.jsonc, logo.txt "$env:APPDATA\fastfetch" -Force
fastfetch
```

## Personalización

### Discos

Hay una línea por unidad: `C:`, `D:` y `E:`. Borra las que no tengas, o copia una y cambia la letra en `key` y en `folders`. En Windows la ruta debe escribirse `"C:\\"`.

### Colores

- **Logo:** `logo.color`.
- **Cajas:** `display.constants`, en formato RGB. `$1` es software, `$2` es hardware y `$4` son los datos secundarios.
- **Barras:** `display.percent` define los límites. Son verdes hasta 60 %, amarillas hasta 85 % y rojas a partir de ahí.

### Otro logo

Reemplaza `logo.txt`. Si el nuevo tiene otro ancho, ajusta la columna del borde derecho, que es el `121` de `"\u001b[121G"`:

```text
columna = ancho del logo + 3 (márgenes) + 58 (ancho de la caja)
```

El logo incluido mide 60 caracteres: `60 + 3 + 58 = 121`.

## Privacidad

El panel muestra tu usuario, el nombre del equipo y tu IP local. Revísalo antes de compartir una captura. Para ocultar la IP, borra la línea con `"type": "localip"`.
