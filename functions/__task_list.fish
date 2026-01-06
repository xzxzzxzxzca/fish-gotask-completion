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
    set -l max_hint
    if set -q TASK_COMPLETION_HINT_MAX
        if string match -q -r '^[0-9]+$' -- $TASK_COMPLETION_HINT_MAX
            if test $TASK_COMPLETION_HINT_MAX -gt 0
                set max_hint $TASK_COMPLETION_HINT_MAX
            end
        end
    end
    if set -q TASK_COMPLETION_STRIP_EMOJI
        set jq_filter '
            (.tasks // .Tasks // [])[]
            | .name as $name
            | (.desc // .description // .summary // "") as $desc
            | ($desc | gsub("[^ -~]"; "")) as $desc
            | if $max > 0 then (if ($desc | length) > $max then ($desc[0:$max] + "...") else $desc end) else $desc end
              as $desc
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
            | if $max > 0 then (if ($desc | length) > $max then ($desc[0:$max] + "...") else $desc end) else $desc end
              as $desc
            | if ($name | length) > 0 and ($desc | length) > 0 then ($name + "\t" + $desc)
              elif ($name | length) > 0 then $name
              elif ($desc | length) > 0 then $desc
              else empty
              end
        '
    end

    if test -n "$max_hint"
        echo $json | jq -r --argjson max $max_hint "$jq_filter" 2>/dev/null
    else
        echo $json | jq -r --argjson max 0 "$jq_filter" 2>/dev/null
    end
end
