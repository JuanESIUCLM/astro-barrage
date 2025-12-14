#!/bin/sh
printf '\033c\033]0;%s\a' Astro-Barrage
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Astro-Barrage.x86_64" "$@"
