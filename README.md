# fish go-task completion

Fish shell autocompletion for go-task (`task`) task names.

## Install
Option 1: copy files into your fish config

```bash
mkdir -p ~/.config/fish/completions ~/.config/fish/functions
cp completions/task.fish ~/.config/fish/completions/
cp functions/__task_list.fish ~/.config/fish/functions/
```

Option 2: symlink from this repo

```bash
mkdir -p ~/.config/fish/completions ~/.config/fish/functions
ln -s (pwd)/completions/task.fish ~/.config/fish/completions/task.fish
ln -s (pwd)/functions/__task_list.fish ~/.config/fish/functions/__task_list.fish
```

Reload fish or run:

```fish
source ~/.config/fish/completions/task.fish
```

## Usage
Type `task <TAB>` in a directory with a `Taskfile.yml` or `Taskfile.yaml`.
