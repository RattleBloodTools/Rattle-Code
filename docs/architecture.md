# Architecture overview

## Native workbench

src/main.rt is the Linux application entry point. It opens the native X11 window implemented in src/workbench_window.rt. The window connects the split-view and workbench layout models, the theme model, filename filtering, and the workbench tree.

RC-16 adds an interactive editor path. `src/editor_session.rt` wraps the migrated document model with key/cursor operations, undo/redo, persistence, external-change checks and the migrated find controller. The X11 layer routes keys and mouse clicks, draws the caret and scroll window, shows the find/replace overlay, opens a Save As field for untitled documents, and exposes a Command Palette built from `command_palette` and `quick_input` (using `quick_input_view` geometry and paging).

The current UI is still intentionally small. Workspace navigation, an expandable Explorer, fuzzy filename search, workspace text search (Ctrl+Shift+F), Problems, Ctrl+Space word completions, F12 word highlights, editor hover and the editor status bar are connected. An open file can be edited and saved. There is one active document; tabs, native file dialogs, system clipboard, syntax highlighting, GPU rendering, and extension hosting remain unconnected. See [RC-17-workbench-interactions.md](RC-17-workbench-interactions.md) and [RC-18-explorer-editor-surface.md](RC-18-explorer-editor-surface.md).

## Migrated modules

Most files in src/ are focused Rattle modules adapted from RSCode. Source headers identify upstream files. Tests are kept under tests/ and the module runner assembles them using the pinned Rattle compiler. RC-16 and RC-17 portable view/service modules return data or plans instead of GPUI elements; the branch-local reports are [RC-16-editor-interaction.md](RC-16-editor-interaction.md) and [RC-17-workbench-interactions.md](RC-17-workbench-interactions.md).

Do not assume that a module is connected to the visible window just because it is present in src/. Update this page and the README when a feature becomes usable from the UI.
