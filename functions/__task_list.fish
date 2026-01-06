function __task_list --description 'List go-task tasks for fish completion'
    if not command -q task
        return 0
    end
    if not command -q jq
        return 0
    end

    # Prefer list-all for namespaced tasks; ignore stderr so completions stay quiet.
    set -l json (command task --list-all --json 2>/dev/null)
    if test -z "$json"
        return 0
    end

    echo $json | jq -r '.tasks[]?.name, .Tasks[]?.name' 2>/dev/null
end
