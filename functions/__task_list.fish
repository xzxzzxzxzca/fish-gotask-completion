function __task_list --description 'List go-task tasks for fish completion'
    if not command -q task
        return 0
    end

    # Prefer list-all for namespaced tasks; ignore stderr so completions stay quiet.
    set -l output (command task --list-all 2>/dev/null)
    if test (count $output) -eq 0
        return 0
    end

    for line in $output
        set -l trimmed (string trim -- $line)
        if test -z "$trimmed"
            continue
        end

        # Skip headers and non-task lines.
        if string match -q -r 'Available tasks' -- $trimmed
            continue
        end
        if string match -q -r '^task:' -- $trimmed
            continue
        end
        if string match -q -r '^Taskfile:' -- $trimmed
            continue
        end
        if string match -q -r '^Usage:' -- $trimmed
            continue
        end

        set -l name (string replace -r ':\\s+.*$' '' -- $trimmed)
        set name (string trim -- $name)
        if test -z "$name"
            continue
        end

        # task output may include trailing markers; strip common suffixes.
        set name (string replace -r '\s+\*\s*$' '' -- $name)

        echo $name
    end
end
