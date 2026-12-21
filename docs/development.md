# Development setup

Rattle Code currently builds on Linux x86-64. Windows users can use WSL2 with WSLg for the native X11 window.

## Pinned toolchain

The repository does not bundle the compiler or standard library. Obtain the matching Rattle source archive and prebuilt compiler archive from the project maintainers. Run tools/prepare-local.sh with those two files and a destination directory. It verifies the recorded SHA-256 values before extracting the compiler and library.

~~~sh
eval "$(sh tools/prepare-local.sh /path/to/rattle-source.zip /path/to/rattle-prebuilt.tar.zst .local/rattle)"
~~~

Keep the archives and extracted compiler outside version control. The output exports RATTLE_BIN and RATTLE_LIBRARY for the current shell.

## Build and run

~~~sh
sh tools/test-workbench.sh
sh tools/build-workbench.sh
sh tools/run-workbench.sh /path/to/workspace
~~~

The run script opens the native window and defaults to the current directory when no workspace argument is given.

## Full module suite

~~~sh
sh tools/run-all.sh
~~~

The full suite compiles the migrated top-level modules and runs their checks. It can require substantially more memory than the focused window check.