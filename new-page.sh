#!/bin/sh

set -eu

DEFAULT_POST="source/posts"

help="\
Usage: $(basename "$0") TITLE [PATH]

Positional argument:
    TITLE   Title of the page

Optional argument:
    PATH    Folder to store new page (default: $DEFAULT_POST)
"

if [ $# -eq 0 ]; then
    printf "%s\n" "$help"
    exit 0
fi

title="$1"
path="${2:-"$DEFAULT_POST"}"
date="$(date +%Y-%m-%d)"

title_url="$(echo "$title" |\
             sed -E "s/[^a-zA-Z0-9 -]//g; s/ +/-/g" |\
             tr "[:upper:]" "[:lower:]")"

dest="$path/$title_url"

front_matter="\
        <h1>$title</h1>
        <time datetime="$date">$date</time>"

mkdir -p "$dest"

printf "%s\n\n" "$front_matter" > "$dest/index.html"

printf "Created new page %s\n" "$dest/index.html"
