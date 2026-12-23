# Functional branch map

The migration history is split into feature branches by functional area. These branches form a review stack: each branch adds one area on top of the preceding branch. Review them in order and retarget a branch to develop after its parent has merged.

| Branch | Scope |
| --- | --- |
| feature/RC-01-source-control | Source control models and history |
| feature/RC-02-search-navigation | Search queries, navigation, and quick input |
| feature/RC-03-config-keybindings | Settings, configuration, schemas, and keybindings |
| feature/RC-04-layout-rendering | Layout, rendering, and scene models |
| feature/RC-05-debug-testing-tasks | Debugging, task, diagnostics, and test models |
| feature/RC-06-workspace-files | Workspace, file services, and storage |
| feature/RC-07-terminal-process | Terminal, shell, and process models |
| feature/RC-08-extension-host | Extension models, APIs, and host integration |
| feature/RC-09-notebooks-diffs | Notebook and diff models |
| feature/RC-10-editor-interactions | Editing, cursor, selection, and document behavior |
| feature/RC-11-language-syntax | Language, Unicode, token, and syntax models |
| feature/RC-12-core-primitives | Shared runtime primitives and test harness |
| feature/RC-13-workbench-shell | Native window, assets, and build/run scripts |
| docs/RC-14-open-source-onboarding | Public documentation and contributor workflow |
| fix/RC-15-posix-test-runner | Portable full-suite runner for minimal Linux environments |
| feature/RC-16-editor-interaction | Interactive editing, find/replace, Save As, command palette, and supporting view/service ports |
| feature/RC-17-workbench-interactions | Problems, Explorer nav/find, workspace text search, suggest, Open Editors, status pickers |
| feature/RC-18-explorer-editor-surface | Expandable Explorer, breadcrumbs, editor hover, F12 word navigation |
| feature/RC-19-tabs-output-terminal | Editor tab strip, Output panel filter, portable terminal buffer and group |

Do not create these as empty branches in a new checkout. New work should use the next available RC number and a branch for one reviewable module or feature. See CONTRIBUTING.md for pull request rules.
