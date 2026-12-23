#!/usr/bin/env dash

title="$1"
shift
foot -T "$title" -o environment.TIT="$title" "$@"
