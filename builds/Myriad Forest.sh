#!/bin/sh
printf '\033c\033]0;%s\a' Myriad Forest (Copy)
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Myriad Forest.x86_64" "$@"
