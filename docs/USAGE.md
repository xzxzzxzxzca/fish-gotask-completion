# Usage

## Basic
1. Change into a directory that contains a Taskfile (`Taskfile.yml` or `Taskfile.yaml`).
2. Type `task <TAB>` to list task names.

## Namespaced tasks
If your Taskfile contains namespaced tasks like `lint:go` or `lint:js`, they will appear as-is in completions.

## Descriptions
If your Taskfile defines task descriptions, they will appear as completion hints.

## Emoji stripping
Set `TASK_COMPLETION_STRIP_EMOJI=1` to remove non-ASCII characters (including emoji) from descriptions if your terminal mis-renders them.

## Hint length
Set `TASK_COMPLETION_HINT_MAX=40` (or any positive integer) to truncate long descriptions. The truncation appends `...`.

## Refreshing completions
Completions are generated on demand by running:

```bash
task --list-all --json
```

If you add tasks and don't see them immediately, check that `task --list-all` shows them. If it does, reload fish:

```fish
functions -e __task_list
```

Then try `task <TAB>` again.
