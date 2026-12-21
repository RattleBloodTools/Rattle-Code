# Contributing

Thanks for helping improve Rattle Code. The project is an early Linux prototype, so small, focused changes are easiest to review.

## Before coding

1. Check existing issues and pull requests.
2. Open an issue for a new feature or a substantial design change.
3. Fork Rattle-Code and create a branch for one real feature or module.

Use these branch prefixes:

- feature/RC-XX-short-description for a feature or module.
- fix/RC-XX-short-description for a bug fix.
- docs/RC-XX-short-description for documentation.
- chore/RC-XX-short-description for maintenance.

Use the next available RC number from the issue or project board. Keep names short and use lowercase kebab-case. Do not create placeholder branches.

## Pull requests

Contributor pull requests should target develop. Maintainers may use stacked pull requests for dependent migration areas; each pull request should still have a clear scope and be retargeted to develop as its parent changes merge.

A pull request should:

- Explain the user-visible or module-level change.
- Link the issue when one exists.
- Include focused tests or fixtures for behavior changes.
- Report the exact Rattle compiler and commands used.
- Preserve upstream notices and source attribution.
- Avoid generated binaries, local toolchains, checkpoints, and private work logs.

Reviewers should check behavior, error paths, test coverage, portability, and licensing comments before approving. Resolve review conversations before merging.

## Commits and code

Use short Conventional Commit messages, such as:

~~~text
feat(editor): add bracket navigation
fix(workbench): keep search spacing aligned
test(workspace): cover missing folder handling
docs: explain the local Rattle toolchain
~~~

Keep functions cohesive and names specific. Prefer clear control flow over clever abstractions. Add comments only when they explain a non-obvious rule or constraint. Do not reformat unrelated files.

Follow the repository .editorconfig settings. Keep source and shell files in UTF-8 with LF line endings.

## Verification

For changes to the native window, run:

~~~sh
sh tools/test-workbench.sh
sh tools/build-workbench.sh
~~~

For module changes, run the affected checks and the full suite when practical:

~~~sh
sh tools/run-all.sh
~~~

Use the pinned Rattle compiler and matching standard library. Mention any command that could not be run in the pull request.

## Merge policy

Changes enter develop through pull requests. main is reserved for reviewed release-ready work. Do not force-push to protected branches or merge a pull request while required review conversations remain open.