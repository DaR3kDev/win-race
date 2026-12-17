# Perfil de PowerShell

Perfil que se ejecuta al abrir PowerShell 7 y une las demás piezas: panel, prompt, iconos y predicciones.

## Qué hace

| Sección        | Función                                            |
| -------------- | -------------------------------------------------- |
| Fastfetch      | Muestra el panel al abrir y al limpiar la terminal |
| Oh My Posh     | Carga el tema del prompt                           |
| Terminal-Icons | Añade iconos a los archivos y carpetas de `ls`     |
| PSReadLine     | Sugiere comandos del historial en forma de lista   |

Las tres primeras secciones se omiten si falta la herramienta o el archivo del tema.

## Limpiar la terminal

| Acción          | Resultado                                          |
| --------------- | -------------------------------------------------- |
| `cls` o `clear` | Limpia y vuelve a mostrar el panel                 |
| `Ctrl+L`        | Hace lo mismo, y descarta lo que estés escribiendo |
| `Clear-Host`    | Limpia sin mostrar el panel                        |

## Requisitos

- [PowerShell 7](https://github.com/PowerShell/PowerShell)
- La configuración de [`fastfetch`](../fastfetch) y [`oh-my-posh`](../oh-my-posh)
- Terminal-Icons (opcional)

```powershell
winget install Microsoft.PowerShell
```

```powershell
Install-Module Terminal-Icons -Scope CurrentUser
```

## Instalación

Desde esta carpeta, en PowerShell 7. Si ya tienes un perfil, guarda una copia antes:

```powershell
if (Test-Path $PROFILE) { Copy-Item $PROFILE "$PROFILE.bak" }
```

Después copia el perfil y cárgalo:

```powershell
New-Item -ItemType Directory -Force (Split-Path $PROFILE)
Copy-Item Microsoft.PowerShell_profile.ps1 $PROFILE -Force
. $PROFILE
```

## Ocultar los mensajes de inicio

Para que no aparezcan la versión de PowerShell ni el tiempo de carga, en Windows Terminal abre **Configuración → PowerShell → Línea de comandos** y escribe:

```text
pwsh.exe -NoLogo -NoProfileLoadTime
```

## Personalización

- **Otro tema:** cambia la ruta de `$ompConfig`.
- **Sugerencias en la misma línea:** cambia `ListView` por `InlineView`.
- **Tamaño del historial:** cambia el valor de `MaximumHistoryCount`.
