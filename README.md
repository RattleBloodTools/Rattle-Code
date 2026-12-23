# Rattle Code

<p align="center"><img src="assets/branding/rattle-code-logo.png" alt="Rattle Code logo" width="200"></p>

Rattle Code is an early native code editor written in Rattle. The repository contains a broad, partial migration of editor and workbench logic adapted from RSCode, plus an initial Linux window shell.

![Rattle Code welcome screen](docs/images/rattle-code-welcome.png)

## Current state

The Linux x86-64 X11 shell opens a resizable workbench with the Rattle Code mark, activity icons, workspace navigation, fuzzy filename search, and an interactive editor. You can edit an opened text file, move with the keyboard or click, undo/redo, find/replace within the document, open an untitled editor, save with conflict checks, and run common commands from the F1/Ctrl+Shift+P Command Palette. Modified tabs show `*`, and the caret/scroll view and status bar track the editing session.

Migrated modules and tests cover more editor and workbench behavior than the window currently exposes. There is one active document; tabs, syntax highlighting, native file dialogs, system clipboard, extension hosting, and GPU rendering are not connected yet. Treat this as an active prototype, not a complete IDE.

RC-16 adds 15,690 lines of implementation and 9,823 lines of tests. See [the RC-16 report](docs/RC-16-editor-interaction.md) for the module map, verified commands, and remaining limits.

## Build and run

The native application currently targets Linux x86-64 and uses the pinned Rattle compiler and matching standard library. It builds with Rattle's experimental unproved mode. X11 or WSLg is required to display the window.

Prepare a local toolchain from the matching Rattle source archive and prebuilt compiler archive. The script checks the SHA-256 values recorded in the script and prints environment exports:

~~~sh
eval "$(sh tools/prepare-local.sh /path/to/rattle-source.zip /path/to/rattle-prebuilt.tar.zst .local/rattle)"
~~~

Run the focused window checks and start the app:

~~~sh
sh tools/test-workbench.sh
sh tools/run-workbench.sh /path/to/workspace
~~~

Build without running:

~~~sh
sh tools/build-workbench.sh
~~~

The full migrated module suite, including all RC-16 modules, can be run with:

~~~sh
sh tools/run-all.sh
~~~

The full suite and the native window require the pinned compiler to be available through RATTLE_BIN and RATTLE_LIBRARY. Keep the compiler archives outside the repository. Both workbench scripts assemble the complete module graph; the focused check calls the full-suite harness with RATTLE_TEST_FILTER=workbench_window.

## Project layout

- src/ contains the Rattle modules and native workbench shell.
- tests/ contains module checks and fixtures.
- bench/ and tools/ contain benchmark, build, run, and verification scripts.
- assets/branding/ contains the source logo; assets/ contains the RGBA assets loaded by the native window.
- docs/ contains contributor guidance and the initial workbench screenshot.

## Contributing

Start with [CONTRIBUTING.md](CONTRIBUTING.md) and the [module branch map](docs/branch-map.md). Branch names identify a real feature or module, for example feature/RC-01-source-control or feature/RC-10-editor-interactions. Contributors should fork the repository and open pull requests against develop.

## License and attribution

Rattle Code is distributed under Apache-2.0. Some modules are adapted from RSCode and Visual Studio Code, and some algorithms and data have separate upstream notices. Read [NOTICE](NOTICE), [GHOSTTY-NOTICES.txt](GHOSTTY-NOTICES.txt), [GPUI-FAST-LICENSE.txt](GPUI-FAST-LICENSE.txt), and [UNICODE-NOTICE.txt](UNICODE-NOTICE.txt) before redistributing third-party material.

Rattle Code is an independent project and is not affiliated with Microsoft, Visual Studio Code, RSCode, Zed, or Longbridge.
