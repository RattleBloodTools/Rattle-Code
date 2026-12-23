# RC-17 workbench interactions

Portable models for Problems, Explorer list commands, Explorer find, workspace
text search, Open Editors, suggest widget and editor status pickers. The X11
window owns drawing and file I/O; `WorkbenchSession` owns the interaction
state those surfaces share.

## Backend

- `markers_filter.rt` — Problems filter text, `@source:` and include/exclude globs.
- `problems_view.rt` / `problems_table.rt` — tree and table of `MarkerService` rows.
- `explorer_keyboard.rt` — listCommands on an Explorer row snapshot.
- `explorer_find.rt` — fuzzy/contiguous name filter without a ripgrep host.
- `workspace_text_search.rt` — walk the workspace, apply globs, run `editor_search`.
- `open_editors.rt` — Open Editors grouping, sort and dirty flags.
- `editor_status.rt` — status-bar pickers and indent/EOL/language actions.
- `suggest_widget.rt` — completion list state, focus and overlay layout.
- `workbench_session.rt` — session that the window drives.

## Visual / window

`workbench_window.rt` wires:

- Ctrl+Shift+F — search in files (sidebar).
- Ctrl+P — file search.
- Ctrl+Space — word completions under the caret.
- Problems panel from live markers.
- Status bar from `StatusParts`.

## Tests

Module tests under `tests/` for each new file, assembled by `tools/run-all.sh`.
