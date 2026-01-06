# fish completion for go-task (https://taskfile.dev)

# Ensure helper is available even when autoloading from a repo checkout.
if not functions -q __task_list
    source (status dirname)/../functions/__task_list.fish
end

complete -c task -f -a '(__task_list)' -d 'Task name'
