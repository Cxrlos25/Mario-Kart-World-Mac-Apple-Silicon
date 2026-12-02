# GUIA COMPLETA: EJECUTAR JUEGOS DE NINTENDO SWITCH EN MAC CON ASTRIS

Guia para instalar y configurar Astris en Mac con Apple Silicon.
Preparada tomando como referencia nuestras pruebas en MacBook Air M4 de 16 GB.

## 1. QUE ES ASTRIS

Astris es un emulador de Nintendo Switch 1 basado en Ryujinx,
adaptado para equipos Mac con procesadores Apple Silicon.

Permite ejecutar juegos compatibles de Nintendo Switch en macOS.

No es necesario compilar cada juego ni utilizar Hermit o nxnative.

## 2. REQUISITOS

- Mac con Apple Silicon: M1, M2, M3, M4 o posterior.
- macOS 15 o posterior.
- 16 GB de RAM recomendados como referencia de nuestras pruebas.
- Espacio suficiente para juegos, firmware y archivos temporales.
- Mando compatible, si se desea jugar con controles externos.
- Copia original de los juegos.

Astris no es un emulador de Nintendo Switch 2.

## 3. DESCARGAR ASTRIS

Repositorio oficial:
https://github.com/V380-Ori/Astris.Binaries

Descargar la ultima version:
https://github.com/V380-Ori/Astris.Binaries/releases/latest

Procedimiento:

1. Abre el enlace de las versiones.
2. Entra en la version mas reciente.
3. Busca la seccion Assets.
4. Descarga el instalador o paquete de Astris para macOS.
5. No descargues Source code como si fuera el instalador.
6. Si recibes un archivo DMG, abrelo y arrastra Astris a Aplicaciones.
7. Si la version distribuye un ZIP con la aplicacion, extraelo y mueve Astris.app a Aplicaciones.
8. Abre Astris.

IMPORTANTE:
Descarga siempre desde el repositorio oficial.

## 4. PRIMER INICIO

1. Abre Astris desde Aplicaciones.
2. Espera a que termine la inicializacion.
3. Si macOS bloquea la aplicacion, abre:
   Ajustes del Sistema > Privacidad y seguridad.
4. Revisa el aviso de seguridad y utiliza Abrir igualmente
   solamente si verificaste que descargaste Astris del repositorio oficial.
5. Vuelve a abrir la aplicacion.

## 5. CONFIGURAR LAS CLAVES (PROD.KEYS)

Astris necesita las claves compatibles para acceder a los
archivos cifrados de los juegos.

Necesitas tu propio archivo:

prod.keys

Este archivo debe proceder de tu propia consola Nintendo Switch.

Procedimiento general:

1. Abre Astris.
2. Busca la opcion para abrir la carpeta de datos del emulador.
   En compilaciones basadas en Ryujinx puede aparecer como:
   File > Open Astris Folder o Open Ryujinx Folder.
3. Entra en la carpeta system.
4. Coloca alli tu archivo prod.keys.
5. Cierra Astris completamente.
6. Vuelve a abrir Astris.

No publiques ni compartas tus claves.

Si tu version ofrece una opcion de instalacion de claves,
tambien puedes utilizarla.

## 6. INSTALAR EL FIRMWARE

El firmware proporciona componentes del sistema Nintendo Switch
que pueden necesitar determinados juegos.

Necesitas una copia del firmware extraida de tu propia consola.

Procedimiento:

1. Abre Astris.
2. Busca Tools > Install Firmware.
3. Selecciona la opcion para instalar desde ZIP o XCI,
   si esta disponible en tu version.
4. Selecciona tu firmware propio.
5. Confirma la instalacion.
6. Espera a que termine.
7. Comprueba que Astris reconoce la version instalada.

Las claves deben ser compatibles con el firmware.

No descargues firmware ni claves desde repositorios de terceros.

## 7. PREPARAR LOS JUEGOS

Astris admite formatos de juegos de Nintendo Switch como:

- XCI: imagen de un cartucho.
- NSP: paquete de contenido de Nintendo Switch.
- NSZ: paquete comprimido compatible con la version del emulador.

Utiliza copias originales obtenidas legalmente desde tus propios juegos.

Organiza tus archivos, por ejemplo:

Nintendo Switch/
    Juegos/
        Juego 1/
        Juego 2/
        Juego 3/

    Actualizaciones/
        Juego 1/
        Juego 2/

    DLC/
        Juego 1/
        Juego 2/

No mezcles las actualizaciones con los archivos del juego
sin identificar correctamente cada contenido.

## 8. AGREGAR LOS JUEGOS A ASTRIS

1. Abre Astris.
2. Entra en Settings.
3. Abre General.
4. Busca Game Library.
5. Pulsa Add game folder.
6. Selecciona la carpeta donde guardaste tus juegos.
7. Confirma la seleccion.
8. Regresa a la biblioteca.

Los juegos compatibles apareceran en la biblioteca.

Si no aparecen, comprueba que seleccionaste la carpeta correcta
y que los archivos son validos.

## 9. INSTALAR ACTUALIZACIONES Y DLC

Las actualizaciones y los DLC son independientes del juego base.

Para gestionar una actualizacion:

1. Localiza el juego en la biblioteca.
2. Haz clic derecho sobre el juego.
3. Selecciona Manage Updates.
4. Pulsa Add.
5. Selecciona tu archivo de actualizacion.
6. Selecciona la version que deseas utilizar.
7. Guarda los cambios.

Para los DLC, utiliza la opcion de gestion de contenido
disponible en la version de Astris.

No instales actualizaciones incompatibles con la version base.

## 10. CONFIGURAR LOS MANDOS

1. Conecta tu mando antes de iniciar el juego.
2. Abre Astris.
3. Entra en Settings.
4. Selecciona Input.
5. Configura Player 1.
6. Selecciona Input: Controller.
7. Selecciona Controller Type: Pro Controller.
8. Selecciona el dispositivo correspondiente.
9. Comprueba los botones y los joysticks.
10. Guarda los cambios.

### Configuracion para dos mandos

En nuestra configuracion anterior utilizamos:

Player 1:
- Input: Controller.
- Controller Type: Pro Controller.
- Dispositivo: primer mando.

Player 2:
- Input: Controller.
- Controller Type: Pro Controller.
- Dispositivo: segundo mando.

Para utilizar teclado como jugador adicional,
configura un perfil independiente y asigna las teclas
desde el apartado Input.

La compatibilidad de los mandos depende del juego y de Astris.

## 11. CONFIGURACION GRAFICA

Para comenzar:

- Mantener los valores globales predeterminados.
- Probar primero la resolucion nativa.
- Mantener VSync activado inicialmente.
- No modificar varias opciones al mismo tiempo.
- Comprobar la estabilidad antes de aumentar la escala.

IMPORTANTE:

En nuestras pruebas anteriores con un Mac M4 se produjo
un cierre inesperado al combinar determinados ajustes
de escala 0.5x/0.75x con AMD FSR.

Para una primera ejecucion, mantener los ajustes Global
y evitar modificaciones agresivas.

Los resultados dependen de cada juego.

## 12. EJECUTAR UN JUEGO

Una vez configurado Astris:

1. Abre la biblioteca.
2. Selecciona el juego.
3. Haz doble clic sobre su portada o nombre.
4. Espera a que se inicialice.
5. Comprueba que responde el mando.
6. Inicia una partida.

La primera ejecucion puede necesitar tiempo para preparar
y compilar shaders.

No cierres el emulador durante ese proceso.

## 13. SOLUCION DE PROBLEMAS

EL JUEGO NO APARECE:

- Comprueba la carpeta de juegos.
- Verifica el formato del archivo.
- Actualiza la biblioteca.

ERROR DE CLAVES:

- Comprueba que prod.keys este instalado.
- Verifica su compatibilidad.
- Reinicia Astris.

ERROR DE FIRMWARE:

- Comprueba que el firmware se haya instalado correctamente.
- Verifica la compatibilidad de las claves.

EL MANDO NO FUNCIONA:

- Conecta el mando antes de abrir Astris.
- Comprueba Input.
- Selecciona Controller.
- Comprueba Pro Controller.
- Verifica el dispositivo seleccionado.

EL JUEGO SE CIERRA:

- Restaura los ajustes graficos Global.
- Comprueba la version de Astris.
- Revisa los registros de errores.
- Prueba nuevamente sin modificaciones adicionales.

## 14. RENDIMIENTO EN MACBOOK AIR M4

Nuestro equipo de referencia:

- MacBook Air M4.
- 16 GB de memoria.
- Astris 1.0.32.
- macOS.

El rendimiento depende de la exigencia de cada juego,
la version del emulador y la configuracion utilizada.

No todos los juegos alcanzaran 60 FPS.

Se recomienda medir cada juego por separado.

## 15. LEGALIDAD

Este proyecto no distribuye juegos ni archivos protegidos.

Cada usuario debe utilizar:

- Sus propios juegos originales.
- Sus propias claves.
- Su propio firmware.

No se incluyen ROM, XCI, NSP, NSZ, prod.keys,
firmware ni contenido protegido de Nintendo.

Astris es un proyecto independiente y no esta afiliado
a Nintendo.

## 16. DESCARGAS OFICIALES

Astris:
https://github.com/V380-Ori/Astris.Binaries

Ultimas versiones:
https://github.com/V380-Ori/Astris.Binaries/releases/latest

Documentacion de configuracion de la base Ryujinx:
https://docs.ryujinx.app/guides/setup-guide/
