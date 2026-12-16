# Oh My Posh

Tema `clean-detailed` para el prompt: bloques de información arriba y la ruta en una segunda línea.

## Ejemplo

Los datos son inventados. Los iconos y colores solo se ven en la terminal.

```text
 [Windows]  [pwsh]  [MEM: 50% | 8/16GB]  [0ms]                    [main]
╭─ ♥ 10:30 | ~ → proyectos → mi-app
╰─
```

## Qué muestra

| Bloque | Contenido |
| --- | --- |
| Sistema | Icono del sistema operativo |
| Shell | Nombre de la shell |
| Memoria | Porcentaje y GB en uso |
| Tiempo | Duración del último comando |
| Git (derecha) | Rama, cambios y stash, solo dentro de un repositorio |
| Segunda línea | Hora y ruta actual |

## Requisitos

- [Oh My Posh](https://ohmyposh.dev/)
- Una [Nerd Font](https://www.nerdfonts.com/) configurada en la terminal

```powershell
winget install JanDeDobbeleer.OhMyPosh
```

## Instalación

Desde esta carpeta:

```powershell
New-Item -ItemType Directory -Force "$env:APPDATA\oh-my-posh"
Copy-Item clean-detailed.omp.json "$env:APPDATA\oh-my-posh" -Force
```

Para cargarlo al abrir PowerShell, usa el perfil de la carpeta [`powershell`](../powershell) o añade esto al tuyo:

```powershell
oh-my-posh init pwsh --config "$env:APPDATA\oh-my-posh\clean-detailed.omp.json" | Invoke-Expression
```

## Personalización

En `clean-detailed.omp.json`:

- **Colores:** `background` y `foreground` de cada bloque. Si cambias un fondo, cambia también ese color en `trailing_diamond`.
- **Formato de hora:** `time_format`. `15:04` es de 24 horas y `03:04 PM` es de 12.
- **Tiempo de ejecución:** `threshold`, en milisegundos. Con `2000` solo aparece si el comando tarda más de 2 segundos.
- **Quitar un bloque:** borra su objeto completo dentro de `segments`.
