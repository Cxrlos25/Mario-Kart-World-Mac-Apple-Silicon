# Mario Kart World — MacBook Air M4

Guía basada en nuestra configuración y pruebas en un MacBook Air M4 de 16 GB.

## Aplicaciones utilizadas

- **Hermit**: prepara, instala y ejecuta el juego.
- **nxnative — `mkw-neo (low memory)`**: motor/perfil usado para Mario Kart World.
- **Terminal**: aplica la configuración y ejecuta las pruebas.
- **macOS**: `powermetrics`, `memory_pressure` y `pmset` para diagnóstico.
- **Astris**: se usó aparte para Mario Kart 8 Deluxe; no ejecuta Mario Kart World.

## Juego original

Usa tu propia copia original de **Mario Kart World**, obtenida legalmente y preparada en tu Mac mediante Hermit. Este repositorio no contiene ni distribuye el juego, ROM, XCI/NSP, firmware, claves ni archivos protegidos de Nintendo. Mario Kart 8 Deluxe es otro juego y sus archivos no sirven para instalar Mario Kart World.

## Pasos que seguimos

1. Instalar Hermit desde su instalador oficial `.pkg` y abrirlo.
2. En Hermit, seleccionar Mario Kart World y el perfil **`mkw-neo (low memory)` de nxnative**.
3. Preparar el juego con tu copia original.
4. En los ajustes del perfil, seleccionar **`DM_FAST_720`** (escala `0.625` y escalador MetalFX).
5. Activar **Performance Mode**. En este perfil equivale a `DM_NVN_SKIP_FS=1` y omite una actualización de reflejos ambientales.
6. Cerrar el juego y ejecutar el comando de aplicación de abajo.
7. Volver a abrir Mario Kart World desde Hermit y probar una carrera.

## Aplicar la configuración probada

Con el juego cerrado y dentro de la carpeta del repositorio, ejecutar:

```bash
bash Scripts/aplicar_60fps.sh
```

El script crea una copia de seguridad de `env.txt` y aplica:

```ini
DM_RENDER_SCALE=0.625
DM_OPMODE=0
DM_NVN_ENC_THREAD=1
DM_NVN_SKIP_FS=1
```

No elimina los demás parámetros de configuración.

## Resultado medido

En una prueba registrada con Performance Mode activado y una ventana de 300 frames:

| Métrica | Resultado |
|---|---:|
| FPS reportados | **60.0 FPS** |
| Frame time p50 / p95 / máximo | 16.40 / 20.39 / 23.90 ms |
| GPU p50 / p95 / máximo | 13.43 / 14.63 / 16.37 ms |

Es un resultado medido en esa prueba, no una garantía de 60 FPS constantes en todas las pistas o escenas.

**Nota sobre la resolución:** `DM_FAST_720` es el preset de renderizado. `DM_RENDER_SCALE=0.625` no demuestra por sí solo que la salida de pantalla sea 1280 × 720; comprobarla con el overlay de nxnative.

## Diagnóstico

Con el juego abierto, después de jugar unos minutos:

```bash
bash Scripts/diagnostico.sh
```

El informe se guarda en el Escritorio como `MARIO_KART_WORLD_DIAGNOSTICO.txt`. `powermetrics` no sustituye una medición de FPS.

## Descargar

```bash
git clone https://github.com/Cxrlos25/Mario-Kart-World-Mac-M4.git
cd Mario-Kart-World-Mac-M4
```
