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

In RC-16 the window uses the editor session, find controller, quick-input model
and command palette, so the workbench scripts assemble the complete module graph.
`test-workbench.sh` is the full-suite harness with
`RATTLE_TEST_FILTER=workbench_window`; `build-workbench.sh` compiles the same
graph into the native executable.

## Full module suite

~~~sh
sh tools/run-all.sh
~~~

The full suite compiles the migrated top-level modules and runs their checks. It can require substantially more memory than the focused window check.

RC-16's final suite run passed all 270 groups. On a checkout hosted in a very
small temporary filesystem, set `TMPDIR` to a larger directory for the run; this
is an environment concern, not a project requirement.
