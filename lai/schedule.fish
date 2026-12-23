#!/usr/bin/env fish

argparse D= -- $argv

begin
    if set -q _flag_D
        echo -n $_flag_D
        echo -ne '\0'
    else
        echo -n $PWD
        echo -ne '\0'
    end

    if test (count $argv) -gt 1
        set -f safe_args (for arg in $argv
            string escape -- $arg
        end)
    else
        set -f safe_args $argv[1]
    end
    echo -n "$safe_args"
    echo -ne '\0'
end >~/fes/zufi/task-scheduler
