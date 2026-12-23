# RC-18 explorer and editor surface

Expandable Explorer tree, breadcrumbs, editor hover, and F12 word navigation.
The native window paints rows from `ExplorerSurface`; disk walks live in
`explorer_tree`.

## Backend

- `explorer_tree.rt` — expand/collapse, sort orders, excluded names.
- `explorer_surface.rt` — list commands plus create/rename/delete plans.
- `breadcrumbs_bar.rt` / `outline_breadcrumbs.rt` — file trail and symbols.
- `hover_widget.rt` / `editor_hover.rt` — hover layout and identifier/marker text.
- `goto_navigation.rt` — F12 occurrences of the word under the caret.

## Visual

- Explorer folders expand with indent and chevrons.
- Breadcrumb trail on the tab bar.
- Hover and suggest overlays.
- Arrow keys on the Explorer when no editor is focused; F2 rename; F12 go to.

## Tests

Module tests under `tests/` assembled by `tools/run-all.sh`.
