# MARIO KART WORLD CHIPS APPLE SILICON

[▶ VER VIDEO DE LA PRUEBA](https://cxrlos25.github.io/Mario-Kart-World-Mac-M4/)

Guía práctica de instalación y optimización de Mario Kart World en Mac con Apple Silicon.

## 1. REQUISITOS E INSTALACIÓN

- Mac con Apple Silicon (M1 en adelante).
- macOS 26 o posterior para Hermit.
- 16 GB de RAM como referencia.
- Copia original del juego.

**Descargar Hermit desde Terminal:**

```bash
mkdir -p "$HOME/Downloads"
URL="$(curl -fsSL https://api.github.com/repos/azmasm/hermit/releases/latest | python3 -c 'import json,sys; d=json.load(sys.stdin); print(next((a["browser_download_url"] for a in d.get("assets",[]) if a["name"].lower().endswith(".pkg")), ""))')"
if [ -z "$URL" ]; then echo "No se encontro el instalador"; exit 1; fi
curl -fL "$URL" -o "$HOME/Downloads/Hermit.pkg"
open "$HOME/Downloads/Hermit.pkg"
```

Instala Xcode, Metal Toolchain y .NET 10 SDK según los requisitos de Hermit.

## 2. PREPARAR EL JUEGO

1. Abre Hermit.
2. Selecciona **+ Build game**.
3. Importa tus archivos originales.
4. Comprueba que reconoce Mario Kart World.
5. Selecciona la compilación compatible y pulsa **Build**.

La primera compilación puede tardar varios minutos o más.

## 3. CONFIGURACIÓN Y RESULTADOS

Equipo probado: MacBook Air M4, 16 GB RAM.

| Parámetro | Configuración |
|---|---|
| Perfil | mkw-neo (low memory) |
| Preset | DM_FAST_720 |
| Render Scale | 0.625 |
| DM_OPMODE | 0 |
| DM_NVN_ENC_THREAD | 1 |
| DM_NVN_SKIP_FS | 1 |
| Performance Mode | Activado |

**Resultados registrados:**

- FPS reportados: 60.
- Frame time p50: 16.40 ms.
- Frame time p95: 20.39 ms.
- GPU p50: 13.43 ms.

Medición de 300 fotogramas. Los resultados pueden variar según el circuito y las condiciones del equipo. La escala de renderizado no equivale necesariamente a la resolución de salida.

## 4. ERRORES Y SOLUCIONES

**Errores gráficos o líneas negras**

![Ejemplo de error gráfico](imagenes/error-grafico.jpeg)

1. Cierra el juego.
2. Abre Hermit.
3. Entra al perfil mkw-neo.
4. Desactiva temporalmente Performance Mode.
5. Abre el juego y comprueba el resultado.

Si empeora, vuelve a activar la opción. No reinstales ni borres archivos.

**Caídas de FPS:**
- Espera a que terminen los shaders.
- Comprueba memoria y temperatura.
- Repite la prueba en las mismas condiciones.

**El juego no abre o presenta fallos:**
- Comprueba la compilación.
- Recupera tu copia de seguridad de env.txt si modificaste parámetros.
- Cambia un solo ajuste por prueba.

## 5. DIAGNÓSTICO Y SEGURIDAD

Para ejecutar el diagnóstico:

```bash
git clone https://github.com/Cxrlos25/Mario-Kart-World-Mac-M4.git
cd Mario-Kart-World-Mac-M4
bash Scripts/diagnostico.sh
```

Genera un informe de CPU, GPU, memoria y estado térmico.

**IMPORTANTE:** Este repositorio contiene documentación, configuraciones y scripts. No incluye el videojuego, ROM, NSP, XCI, firmware ni claves. Cada usuario debe utilizar su propia copia original.

Proyecto independiente, sin afiliación a Nintendo.
