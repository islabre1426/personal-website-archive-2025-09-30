#!/bin/sh

set -eu

home_builder() {
    title="$(sed -nE "s|^[[:space:]]+<h1>(.*)</h1>$|\1|p" "source/index.html")"
    indent_size="8"
    indent="$(printf "%.0s " $(seq "$indent_size"))"

    sed "s/{{TITLE}}/$title/" header.html | cat - "source/index.html"

    printf "%s<ul>\n" "$indent"

    for post in $(find "source/posts" -type f); do
        post_title="$(sed -nE "s|^[[:space:]]+<h1>(.*)</h1>$|\1|p" "$post")"
        post_date="$(sed -nE "s|^[[:space:]]+<time .*>(.*)</time>$|\1|p" "$post")"
        post_path="$(echo "$post" | sed -E "s/source(.*)index.html/\1/")"

        printf "%s<li><time datetime=\"%s\">%s</time> - <a href=\"%s\">%s</a></li>\n" "$indent    " "$post_date" "$post_date" "$post_path" "$post_title"
    done | sort -r

    printf "%s</ul>\n" "$indent"

    cat footer.html
}

home_builder > build/index.html
