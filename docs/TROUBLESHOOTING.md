# Troubleshooting

## No task names appear
- Confirm `task` is on your PATH: `command -v task`
- Confirm `jq` is on your PATH: `command -v jq`
- Confirm the current directory has a Taskfile: `ls Taskfile.yml Taskfile.yaml`
- Run `task --list-all --json` and check that it prints tasks

## Completion shows only header text
If `task --list-all` output is customized by wrappers or aliases, try running `command task --list-all` and ensure the output is plain.

## Emoji or odd spacing in descriptions
Some terminals render emoji with unexpected widths. You can strip non-ASCII characters (including emoji) from descriptions with:

```fish
set -gx TASK_COMPLETION_STRIP_EMOJI 1
```

## Hints are too long
Limit hint length with:

```fish
set -gx TASK_COMPLETION_HINT_MAX 40
```

## Completions are stale
Fish caches function definitions. If you updated the helper, reload it:

```fish
functions -e __task_list
```

## Custom task binary name
This completion targets the `task` command. If you use a different binary name, consider a wrapper function or alias named `task`.
