# RC-19 Editor tabs, Output panel, Terminal buffer

Port of VS Code / RS Code surfaces that the native window can actually click and type into: the editor tab strip, the Output panel, and a portable terminal screen.

## Editor tabs (`src/editor_tabs.rt`)

`EditorTab` holds uri, title, dirty, pin, and preview. Opening a preview tab replaces the current preview. Pinning keeps the tab. Widths follow Fit / Shrink / Fixed (`TAB_HEIGHT` 35, min 50, max 160). `hit_tab` / `hit_close` drive the window. `EditorTabBar` owns open, activate, close, pin, stick, reveal, close-others, close-saved.

The window draws every open tab, hit-tests the strip, and maps Ctrl+Tab / Ctrl+Shift+Tab to activate.

## Output panel (`src/output_panel.rt`)

Wraps `crate::output::Output`. Channels register by id, append `Content::Append` / `Reset`, filter by `InputBox` text and log-level flags, and scroll with lock. `OUTPUT_VIEW_ID` is `workbench.panel.output`. Opening a workspace writes a line to the Rattle Code channel. Panel tab OUTPUT draws `visible_lines`.

## Terminal (`src/terminal_buffer.rt`, `terminal_instance.rt`, `terminal_group.rt`)

`TerminalBuffer` is an 80×24 cell grid with 5000-line scrollback. It handles printable text, CR, LF, TAB, backspace, CSI CUP/SGR/ED/EL and a small OSC skip. SGR covers reset, bold, dim, inverse, and 30–37 / 40–47 / 90 / 97.

`TerminalInstance` is one panel session: title from cwd, prompt `{dir}$ `, Ctrl-C, backspace, and local `cd` / `pwd` / `ls` / `clear`. There is no PTY in this branch; unknown commands print `command not found`.

`TerminalGroup` creates, cycles, kills, and focuses instances. Ctrl+` shows the panel on TERMINAL and focuses input. Typed characters go to the active buffer.

## Window wiring

`WelcomeState` now owns `tab_bar`, `output_panel`, `terminals`, and `terminal_focus`. Opening a file opens a preview tab. Closing the editor closes the active tab. Panel tabs still use PROBLEMS / OUTPUT / DEBUG CONSOLE / TERMINAL.

## Tests

`tests/editor_tabs.rt`, `tests/output_panel.rt`, `tests/terminal_buffer.rt`, `tests/terminal_instance.rt`, `tests/terminal_group.rt`.
