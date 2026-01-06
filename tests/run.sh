#!/usr/bin/env bash
set -euo pipefail

if ! command -v fish >/dev/null 2>&1; then
  echo "fish not found; skipping"
  exit 0
fi

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

fish -n "$repo_root/completions/task.fish"
fish -n "$repo_root/functions/__task_list.fish"

mock_dir=$(mktemp -d)
trap 'rm -rf "$mock_dir"' EXIT

cat <<'TASK' > "$mock_dir/task"
#!/usr/bin/env sh
if [ "$1" = "--list-all" ]; then
  cat <<'OUT'
task: Available tasks for this project:
build: Build the project
lint: Lint the project
lint:js: Lint JS
OUT
fi
TASK
chmod +x "$mock_dir/task"

result=$(fish -c "set -gx PATH $mock_dir:\$PATH; source $repo_root/functions/__task_list.fish; __task_list" | tr '\n' ' ')

expected="build lint lint:js "
if [ "$result" != "$expected" ]; then
  echo "unexpected completion list: '$result'"
  exit 1
fi

echo "ok"
