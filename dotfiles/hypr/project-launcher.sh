#!/usr/bin/env bash

dir="$HOME/.config/hypr/projects"

project=$(
  find "$dir" -maxdepth 1 -type f -name '*.sh' -printf '%f\n' |
    sed 's/\.sh$//' |
    sort |
    fuzzel --dmenu
)

[[ -n "$project" && -f "$dir/$project.sh" ]] || exit 0

exec bash "$dir/$project.sh"
