# RC-16: interactive editor and command palette

RC-16 turns the read-only Linux workbench preview into an editing session. The
branch is `feature/RC-16-editor-interaction` and is based on `develop` at
`5174055` (the merge of RC-15).

## What the window can do now

- Open a workspace file from the Explorer or filename search and edit it with
  printable keys, Enter, Tab, Backspace, Delete, arrows, Home/End,
  PageUp/PageDown and Ctrl+Left/Right word movement. Shift extends the selection.
- Click inside the editor to place the caret. The view scrolls to keep the caret
  visible, marks a modified tab with `*`, and reports line, column, filename and
  dirty state in the status bar.
- Undo and redo with Ctrl+Z and Ctrl+Y/Ctrl+Shift+Z. Ctrl+A, Ctrl+C, Ctrl+X and
  Ctrl+V use the document model; the clipboard is currently an in-memory workbench
  buffer, not the system clipboard.
- Save with Ctrl+S. Untitled documents open a Save As field with Ctrl+Shift+S.
  Normal saves reject an externally modified target; a palette command can force
  the save. The palette also exposes Revert, New Text File and Close Editor.
- Find in the active document with Ctrl+F; type the query, use Enter or
  Shift+Enter for the next/previous match, and Escape to close. Ctrl+H reveals
  replace. Alt+C, Alt+W, Alt+R and Alt+P toggle case, whole word, regex and
  preserve case. Enter in the replace field replaces the current match and
  Alt+Enter replaces all. F3 and Shift+F3 repeat navigation.
- Open the Command Palette with F1 or Ctrl+Shift+P. It uses the migrated command
  palette ordering/MRU code and the quick-input model; Up/Down, Enter, Escape,
  typing and clicking a row work.

The Explorer filename search and the existing theme, sidebar, panel and activity
bar controls remain available.

## Migrated modules

All line counts are physical lines from the final RC-16 files, including comments
and blank lines. The implementation total does not include tests or documentation.

| Rattle module | Lines | Upstream RSCode source and scope |
| --- | ---: | --- |
| `src/editor_session.rt` | 593 | Workbench-facing editing session over `document_editor`; save/revert/conflict rules and find-controller invocation adapted from `editor/edit.rs`, `workbench/text_files.rs`, `workbench/find_widget.rs` and `workbench/editor_view.rs`. |
| `src/input_box_view.rt` | 1290 | `workbench/input_box_view.rs`: input editing, selection/IME state, key mapping, wrapping, caret geometry and mouse handling. |
| `src/find_widget.rt` | 1535 | `workbench/find_widget.rs`: find widget state, options, history, commands, match marks, announcements, layout and sash behavior. |
| `src/quick_input_view.rt` | 2256 | `workbench/quick_input_view.rs`: quick-input controller, list geometry, row/button/header views, scrolling and selection visuals. |
| `src/workbench_text_files.rt` | 1694 | `workbench/text_files.rs` plus untitled/language helpers: text-file models, dirty/conflict rules, Save As/revert, disk-following and untitled naming. |
| `src/search_view_model.rt` | 1705 | `workbench/search_view.rs`: search fields/options, result rows, selection, previews, replace preview and search result lifecycle. |
| `src/search_actions.rt` | 2355 | `workbench/search_actions.rs`: search/replace commands, context keys, query planning, history, result updates and replacement plans. |
| `src/suggest_controller.rt` | 1538 | `workbench/suggest_controller.rs`: completion session lifecycle, provider answers, triggers, acceptance, pending edits and settings. |
| `src/explorer_actions.rt` | 1780 | `workbench/explorer_actions.rs`: create/rename/delete/copy/move/import plans, merge/collision handling, drag/drop validation and undo-friendly operations. |
| `src/workbench_window.rt` | +935 | X11 integration: editor key/mouse routing, find overlay, command palette, Save As prompt, caret rendering and scroll offset. |
| `src/lib.rt` | +9 | Module declarations for the new ports. |
| **Implementation total** | **15,690** | New standalone modules plus net additions to the existing window and module root. |

The new test files and the extended `tests/workbench_window.rt` add **9,823**
lines, for **25,513** new implementation-plus-test lines in total. Test lines are
kept separate because they are not executable editor behavior.

## Design boundaries

`editor_session` owns document state, history, find state and persistence. The
window owns focus, overlay state, key routing and rendering. X11 code does not
contain document-editing logic, and the ported services do not depend on GPUI,
async tasks or window handles.

The ports are portable decision models, not copies of upstream GPUI views. They
keep the upstream command/result behavior and either return plans or accept
callbacks at the boundary where the original awaited a host, dialog, timer or
renderer. Each module header cites its upstream source and lists its omissions.

## Verification

Pinned compiler: Rattle `3237c1496` (`x86_64-linux`, unproved build), with its
matching standard library from the local toolchain storage.

Executed on the final tree:

```sh
TMPDIR=/dev/shm RATTLE_THREADS=2 sh tools/run-all.sh
# exit 0: 270 PASS groups
# compiler: 11.11 s, peak RSS 3,451,200 KiB
# test process: 10.50 s, peak RSS 737,120 KiB

TMPDIR=/dev/shm RATTLE_THREADS=2 sh tools/test-workbench.sh
# exit 0: PASS workbench_window

TMPDIR=/dev/shm OUT=/dev/shm/rattle-code-rc16 sh tools/build-workbench.sh
# exit 0: executable 1.2 MiB

DISPLAY=:0 /dev/shm/rattle-code-rc16 /path/to/workspace
# reported: Rattle Code welcome <id> (1280x760) on /tmp/.X11-unix/X0
# remained open until terminated by the 3 s smoke-test timeout
```

`TMPDIR=/dev/shm` was used only because the disposable WSL distro had a small
root filesystem; it is not required by the repository scripts on a normal Linux
host.

## Known limits

- The window has one active document. It does not yet support tabs, splitting,
  native file dialogs or unsaved-change confirmation on close/exit.
- The visual editor has no syntax highlighting, mouse drag-selection, minimap or
  GPU rendering. Indentation on Enter copies the current line's leading
  whitespace; language-aware auto-indent is available in the model but not wired
  to the key path.
- Text files are opened as UTF-8. Encoding selection, BOM handling in the visual
  path, binary files and very large files are not exposed in the window.
- The clipboard used by the window is internal. The system clipboard is not
  connected.
- The migrated search result tree, search/replace-all plans, text-file service,
  completion controller, input-box view and Explorer action plans are covered by
  tests but are not all exposed through the small X11 shell yet. The palette,
  editor find overlay and editor persistence are the wired paths.
- The runtime still uses Rattle's `--unproved` mode. Passing the module suite is
  not a formal proof of the application, and it is not a claim of full RSCode
  parity.

## Reproduction notes

Branch creation, commits and pull-request workflow follow
[CONTRIBUTING.md](../CONTRIBUTING.md). RC-16 is one reviewable increment on top of
the RC-15 baseline; the branch map records its place in the migration series.
