# Architecture overview

## Native workbench

src/main.rt is the Linux application entry point. It opens the native X11 window implemented in src/workbench_window.rt. The window connects the split-view and workbench layout models, the theme model, filename filtering, and the workspace preview.

The current UI is intentionally small. Workspace navigation and fuzzy filename search are connected. The source preview is read-only. Editing, saving, syntax highlighting, native file dialogs, clipboard support, GPU rendering, and extension hosting remain unconnected.

## Migrated modules

Most files in src/ are focused Rattle modules adapted from RSCode. Source headers identify many upstream files. Tests are kept under tests/ and the module runner assembles them using the pinned Rattle compiler.

Do not assume that a module is connected to the visible window just because it is present in src/. Update this page and the README when a feature becomes usable from the UI.