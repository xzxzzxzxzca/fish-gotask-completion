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

    # Output as "name<TAB>description" when both are present so fish renders hints.
    set -l jq_filter
    if set -q TASK_COMPLETION_STRIP_EMOJI
        set jq_filter '
            (.tasks // .Tasks // [])[]
            | .name as $name
            | (.desc // .description // .summary // "") as $desc
            | ($desc | gsub("[^ -~]"; "")) as $desc
            | if ($name | length) > 0 and ($desc | length) > 0 then ($name + "\t" + $desc)
              elif ($name | length) > 0 then $name
              elif ($desc | length) > 0 then $desc
              else empty
              end
        '
    else
        set jq_filter '
            (.tasks // .Tasks // [])[]
            | .name as $name
            | (.desc // .description // .summary // "") as $desc
            | if ($name | length) > 0 and ($desc | length) > 0 then ($name + "\t" + $desc)
              elif ($name | length) > 0 then $name
              elif ($desc | length) > 0 then $desc
              else empty
              end
        '
    end

    echo $json | jq -r "$jq_filter" 2>/dev/null
end
