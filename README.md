# MARIO KART WORLD EN MACBOOK AIR M4

Guía completa para instalar, configurar y optimizar Mario Kart World
en Mac con Apple Silicon.

Este proyecto documenta nuestras pruebas en un MacBook Air M4 de 16 GB,
utilizando el juego original y las herramientas Hermit y nxnative.

---

# 1. REQUISITOS

Antes de comenzar necesitas:

- Mac con procesador Apple Silicon (M1, M2, M3, M4 o posterior).
- macOS 26 o posterior para Hermit.
- 16 GB de RAM como referencia de nuestro equipo.
- Espacio libre suficiente para compilar el juego.
- Conexión a Internet.
- Tu propia copia original de Mario Kart World.

IMPORTANTE:
Los resultados pueden variar según el procesador, memoria,
versión de macOS y versión del motor.

---

# 2. DESCARGAR LAS APLICACIONES

Descarga las aplicaciones desde sus páginas oficiales.

### A. HERMIT

Aplicacion principal para preparar, compilar e instalar Mario Kart World en Mac.

DESCARGA DIRECTA DESDE TERMINAL

1. Abre Terminal.
2. Copia y pega este bloque completo:

```bash
mkdir -p "$HOME/Downloads"

ASSET_URL="$(curl -fsSL https://api.github.com/repos/azmasm/hermit/releases/latest | python3 -c 'import json,sys; d=json.load(sys.stdin); a=[x["browser_download_url"] for x in d.get("assets",[]) if x["name"].lower().endswith(".pkg")]; print(a[0] if a else "")')"

if [ -z "$ASSET_URL" ]; then
    echo "No se encontro el instalador PKG."
    exit 1
fi

curl -fL "$ASSET_URL" -o "$HOME/Downloads/Hermit.pkg"

echo "Descarga completada."
open "$HOME/Downloads/Hermit.pkg"
```

3. Se descargara y abrira el instalador.
4. Sigue los pasos que aparecen en pantalla.
5. Abre Hermit desde Aplicaciones.

IMPORTANTE: Descarga el instalador desde las versiones oficiales del proyecto.

B. NXNATIVE

Motor de ejecucion utilizado en nuestras pruebas.

No se incluye una descarga independiente de nxnative en esta guia. El proyecto no publica un instalador PKG separado. Conserva el perfil de ejecucion indicado en nuestra configuracion de rendimiento.

C. XCODE

Herramientas de desarrollo y compilación de Apple.

DESCARGA:
https://apps.apple.com/app/xcode/id497799835

Instala también el Metal Toolchain cuando lo solicite Xcode.

### D. .NET 10 SDK

Dependencia utilizada por Hermit.

DESCARGA:
https://dotnet.microsoft.com/en-us/download/dotnet/10.0

IMPORTANTE:
Hermit incluye otras herramientas y comprueba los requisitos
durante su configuración inicial.

No necesitas instalar Python manualmente para utilizar la
aplicación Hermit si su instalador ya proporciona lo necesario.

---

# 3. INSTALAR HERMIT

1. Abre el enlace de descarga de Hermit.
2. Descarga el instalador Hermit-<version>.pkg.
3. Abre el archivo descargado.
4. Sigue los pasos del instalador.
5. Abre Hermit desde Aplicaciones.

Si macOS bloquea la aplicación:

1. Abre Ajustes del Sistema.
2. Entra en Privacidad y seguridad.
3. Busca el aviso de Hermit.
4. Pulsa Abrir igualmente, si aparece.
5. Confirma la apertura.

Hazlo solamente con el instalador descargado del repositorio
oficial del proyecto.

---

# 4. PREPARAR EL JUEGO ORIGINAL

Este proyecto utiliza una copia original de Mario Kart World.

Debes disponer de tus propios archivos del juego, obtenidos
legalmente y preparados desde tu propia copia.

1. Abre Hermit.
2. Selecciona + Build game.
3. Selecciona los archivos originales preparados.
4. Comprueba que Hermit reconoce Mario Kart World.
5. Revisa la versión detectada.
6. Selecciona la compilación recomendada para tu Mac.
7. Pulsa Build.
8. Espera a que termine la compilación.

La primera compilación puede tardar desde varios minutos
hasta algunas horas.

No cierres Hermit durante el proceso.

---

# 5. CONFIGURACIÓN DE RENDIMIENTO

Nuestra configuración de referencia fue realizada en:

- MacBook Air M4.
- 16 GB de memoria.
- Hermit.
- Perfil mkw-neo (low memory), en la versión que utilizamos.
- Mario Kart World original.

Ajustes registrados:

| Parámetro | Valor |
|---|---|
| Perfil | mkw-neo (low memory) |
| Preset | DM_FAST_720 |
| DM_RENDER_SCALE | 0.625 |
| DM_OPMODE | 0 |
| DM_NVN_ENC_THREAD | 1 |
| DM_NVN_SKIP_FS | 1 |
| Performance Mode | Activado |

Estos valores corresponden a nuestro registro de pruebas.
No se garantiza que todos estén disponibles en otras versiones.

Si Hermit ofrece una compilación diferente, no fuerces
parámetros antiguos sin comprobar su compatibilidad.

---

# 6. CÓMO CONSEGUIMOS LOS 60 FPS

Nuestro procedimiento de prueba fue:

1. Preparar el juego original.
2. Abrirlo desde Hermit.
3. Seleccionar el perfil de rendimiento utilizado.
4. Activar Performance Mode.
5. Mantener la escala de renderizado registrada.
6. Iniciar una carrera.
7. Esperar a que se estabilice el rendimiento.
8. Comprobar los FPS mediante el indicador de rendimiento.
9. Registrar los tiempos de fotograma.
10. Comparar los resultados.

RESULTADO REGISTRADO:

| Métrica | Resultado |
|---|---:|
| FPS reportados | 60.0 |
| Frame time p50 | 16.40 ms |
| Frame time p95 | 20.39 ms |
| Frame time máximo | 23.90 ms |
| GPU p50 | 13.43 ms |
| GPU p95 | 14.63 ms |
| GPU máximo | 16.37 ms |

La medición corresponde a una ventana de 300 fotogramas.

No representa una garantía de 60 FPS constantes en todas
las pistas y situaciones.

La resolución final debe comprobarse mediante el indicador
de nxnative. La escala 0.625 no demuestra por sí sola
una salida de pantalla de 1280 × 720.

---

# 7. DIAGNÓSTICO AUTOMÁTICO

Este repositorio incluye un script para medir:

- Consumo de CPU.
- Consumo de GPU.
- Estado térmico.
- Memoria.
- Alimentación.

Para utilizarlo:

1. Descarga el repositorio.
2. Abre Terminal.
3. Copia estos comandos:

git clone https://github.com/Cxrlos25/Mario-Kart-World-Mac-M4.git

cd Mario-Kart-World-Mac-M4

bash Scripts/diagnostico.sh

4. Introduce tu contraseña de macOS cuando se solicite.
5. Espera aproximadamente 60 segundos.
6. Busca el informe en tu Escritorio.

Archivo generado:

MARIO_KART_WORLD_DIAGNOSTICO.txt

Este diagnóstico no sustituye una medición independiente
de FPS.

---

# 8. RESTAURAR LA CONFIGURACIÓN

Antes de modificar parámetros de nxnative, conserva una
copia de seguridad de env.txt.

El script avanzado del repositorio crea una copia de respaldo
antes de modificar el archivo.

Para restaurar una configuración anterior, cierra el juego
y recupera el archivo de respaldo correspondiente.

No elimines archivos de configuración sin tener una copia.

---

# 9. SOLUCIÓN DE PROBLEMAS

EL JUEGO NO ABRE:
- Comprueba que la compilación haya terminado.
- Espera unos minutos en el primer inicio.
- Revisa los registros de Hermit y nxnative.

EL JUEGO PRESENTA TIRONES:
- Espera a que termine la compilación de shaders.
- Comprueba la presión de memoria.
- Revisa el estado térmico.
- Compara los tiempos de fotograma.

APARECEN ERRORES GRÁFICOS:
- Desactiva el último ajuste modificado.
- Recupera la configuración anterior.
- Comprueba la compatibilidad del perfil.

NO SE ALCANZAN LOS 60 FPS:
- Comprueba que se esté utilizando el perfil correcto.
- Verifica Performance Mode.
- Comprueba la escala de renderizado.
- Repite la prueba en las mismas condiciones.

---

# 10. CONTENIDO Y LEGALIDAD

Este repositorio contiene documentación, configuraciones
propias, scripts y resultados de pruebas.

NO CONTIENE:

- El videojuego original.
- ROM, NSP o XCI.
- Firmware de Nintendo.
- Claves de descifrado.
- Archivos originales protegidos.

Cada usuario debe disponer de su propia copia original
y gestionar sus archivos localmente.

Este proyecto es independiente y no está afiliado a Nintendo.

---

# 11. REPOSITORIO

GitHub:
https://github.com/Cxrlos25/Mario-Kart-World-Mac-M4

Objetivo:

Documentar y reproducir nuestras pruebas de rendimiento
en Apple Silicon, buscando 60 FPS, estabilidad y menor
consumo energético.

Proyecto de investigación y optimización independiente.

---

## ERRORES Y SOLUCIONES

En esta seccion documentamos los problemas encontrados durante
las pruebas reales de Mario Kart World en MacBook Air M4.

### 1. Errores gráficos: líneas negras o partes del escenario en negro

![Ejemplo del error gráfico](imagenes/error-grafico.jpeg)

Si aparecen líneas negras o partes del escenario que no se ven bien, no te preocupes. No necesitas reinstalar el juego ni borrar archivos.

Prueba estos pasos:

1. Cierra Mario Kart World.
2. Abre Hermit.
3. Entra en los ajustes del perfil mkw-neo (low memory).
4. Desactiva temporalmente Performance Mode.
5. Abre nuevamente el juego y prueba el mismo circuito.

¿Se solucionó?
- Si desaparecieron los errores, mantén el ajuste desactivado durante tus pruebas.
- Si el problema continúa o empeora, vuelve a activar Performance Mode.

IMPORTANTE: Este cambio es reversible. No borres ni modifiques archivos del juego. Esta es una prueba para identificar el origen del problema, no una solución definitiva garantizada.

### 2. Caidas de FPS durante las carreras

**Problema observado:**
- Descensos momentaneos de 60 a 50 FPS durante situaciones
  de mayor carga grafica.
- Variaciones en los tiempos de fotograma.

**Procedimiento de revision:**
1. Comprobar el perfil mkw-neo (low memory).
2. Esperar la compilacion de shaders.
3. Revisar consumo de CPU y GPU.
4. Comprobar memoria y estado termico.
5. Repetir las pruebas en las mismas condiciones.

### 3. Problemas al modificar la configuracion

**Riesgo:** una modificacion incorrecta de env.txt puede
afectar el funcionamiento del juego.

**Prevencion:**
- Crear una copia de seguridad antes de modificar.
- Cerrar el juego antes de realizar cambios.
- Modificar un parametro por prueba.
- Restaurar el archivo anterior si aparecen problemas.

### 4. Resolucion y escala de renderizado

En una captura de nuestras pruebas, el indicador de nxnative
mostro una salida de 3840x2160.

La escala DM_RENDER_SCALE=0.625 es un parametro de renderizado
interno y no demuestra por si sola la resolucion de salida.

Se debe comprobar la resolucion mediante el indicador
de nxnative.

### 5. Verificacion del rendimiento

Resultados registrados en una prueba de 300 fotogramas:

| Metrica | Resultado |
|---|---:|
| FPS reportados | 60.0 |
| Frame time p50 | 16.40 ms |
| Frame time p95 | 20.39 ms |
| Frame time maximo | 23.90 ms |
| GPU p50 | 13.43 ms |
| GPU p95 | 14.63 ms |
| GPU maximo | 16.37 ms |

Estos resultados corresponden a una prueba concreta.
No garantizan 60 FPS constantes en todas las situaciones.

### 6. Buenas practicas

- No modificar varios parametros simultaneamente.
- Conservar copias de seguridad.
- Registrar cada cambio realizado.
- Comprobar los resultados antes de aplicar nuevos ajustes.
- Documentar los errores y las soluciones verificadas.

**Nota:** Las correcciones propuestas deben comprobarse
mediante pruebas antes de considerarse soluciones definitivas.

## EVIDENCIA EN VIDEO

Registro audiovisual de las pruebas realizadas con Mario Kart World.

[▶ VER VIDEO: ASXACXA.mp4](evidencias/ASXACXA.mp4)
