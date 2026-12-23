# Rattle Code

<p align="center"><img src="assets/branding/rattle-code-logo.png" alt="Logotipo de Rattle Code" width="200"></p>

Rattle Code es un editor nativo en etapa inicial, escrito en Rattle. El repositorio contiene una migración parcial amplia de la lógica del editor y del workbench de RSCode, además de una primera ventana nativa para Linux.

![Pantalla de bienvenida de Rattle Code](docs/images/rattle-code-welcome.png)

## Estado actual

La interfaz para Linux x86-64 y X11 abre un workbench redimensionable con la marca Rattle Code, iconos de actividad, navegación del espacio de trabajo, búsqueda aproximada por nombre y un editor interactivo. Un archivo abierto se puede editar, mover con teclado o ratón, deshacer/rehacer, buscar y reemplazar en el documento, abrir como documento sin título, guardar con comprobación de conflictos y ejecutar comandos frecuentes desde la paleta F1/Ctrl+Shift+P. La pestaña modificada muestra `*`, y el cursor, el desplazamiento y la barra de estado siguen la sesión de edición.

Los módulos migrados y sus pruebas cubren más comportamiento del editor y del workbench que el expuesto por la ventana. Hay un solo documento activo; las pestañas, el resaltado de sintaxis, los diálogos nativos, el portapapeles del sistema, el host de extensiones y el renderizado por GPU todavía no están conectados. Es un prototipo activo, no un IDE completo.

RC-16 añade 15.690 líneas de implementación y 9.823 líneas de pruebas. Consulta [el informe RC-16](docs/RC-16-editor-interaction.md) para el mapa de módulos, los comandos verificados y los límites pendientes.

## Compilar y ejecutar

La aplicación nativa apunta actualmente a Linux x86-64 y usa una versión fijada del compilador Rattle junto con su biblioteca estándar correspondiente. La compilación usa el modo experimental unproved. Se necesita X11 o WSLg para mostrar la ventana.

Prepara una toolchain local con el archivo de fuentes de Rattle y el archivo del compilador precompilado correspondientes. El script verifica los hashes SHA-256 guardados en él e imprime las variables de entorno:

~~~sh
eval "$(sh tools/prepare-local.sh /ruta/rattle-source.zip /ruta/rattle-prebuilt.tar.zst .local/rattle)"
~~~

Ejecuta las comprobaciones de la ventana y abre la aplicación:

~~~sh
sh tools/test-workbench.sh
sh tools/run-workbench.sh /ruta/al/espacio-de-trabajo
~~~

Para compilar sin abrir la ventana:

~~~sh
sh tools/build-workbench.sh
~~~

La suite completa de módulos migrados, incluidos los módulos de RC-16, se ejecuta con:

~~~sh
sh tools/run-all.sh
~~~

La suite y la ventana necesitan el compilador fijado mediante RATTLE_BIN y RATTLE_LIBRARY. Guarda los archivos del compilador fuera del repositorio. Los scripts del workbench ensamblan el grafo completo de módulos; la comprobación focalizada reutiliza el harness completo con RATTLE_TEST_FILTER=workbench_window.

## Licencia y atribuciones

Rattle Code se distribuye bajo Apache-2.0. Algunos módulos adaptan código de RSCode y Visual Studio Code; algunos algoritmos y datos tienen avisos de terceros. Revisa [NOTICE](NOTICE), [GHOSTTY-NOTICES.txt](GHOSTTY-NOTICES.txt), [GPUI-FAST-LICENSE.txt](GPUI-FAST-LICENSE.txt) y [UNICODE-NOTICE.txt](UNICODE-NOTICE.txt).

Consulta [CONTRIBUTING.md](CONTRIBUTING.md) para el flujo de contribución. Rattle Code es un proyecto independiente y no está afiliado a Microsoft, Visual Studio Code, RSCode, Zed ni Longbridge.
