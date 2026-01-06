#!/usr/bin/env bash
set -euo pipefail

if ! command -v fish >/dev/null 2>&1; then
  echo "fish not found; skipping"
  exit 0
fi
if ! command -v jq >/dev/null 2>&1; then
  echo "jq not found; skipping"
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
{"tasks":[{"name":"build","desc":"Build the project"},{"name":"lint","desc":"Lint the project"},{"name":"lint:js","desc":"Lint JS"}]}
OUT
fi
TASK
chmod +x "$mock_dir/task"

result=$(fish -c "set -gx PATH $mock_dir:\$PATH; source $repo_root/functions/__task_list.fish; __task_list" | tr '\n' ' ')

expected=$'build\tBuild the project lint\tLint the project lint:js\tLint JS '
if [ "$result" != "$expected" ]; then
  echo "unexpected completion list: '$result'"
  exit 1
fi

result_trunc=$(fish -c "set -gx PATH $mock_dir:\$PATH; set -gx TASK_COMPLETION_HINT_MAX 5; source $repo_root/functions/__task_list.fish; __task_list" | tr '\n' ' ')

expected_trunc=$'build\tBuild... lint\tLint ... lint:js\tLint ... '
if [ "$result_trunc" != "$expected_trunc" ]; then
  echo "unexpected truncated completion list: '$result_trunc'"
  exit 1
fi

echo "ok"
