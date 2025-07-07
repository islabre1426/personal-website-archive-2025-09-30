#!/bin/sh

set -eu

header="templates/header.html"
footer="templates/footer.html"
tab="$(printf "\t")"

page_title() {
    sed -nE "s|^<h1>(.*)</h1>$|\1|p" "$1"
}

posts_list() {
    posts_path="source/posts"
  
    for post in $(find "$posts_path" -type f -name "*.html"); do
        post_title="$(page_title "$post")"
        post_date="$(sed -nE "s|^<time .*>(.*)</time>$|\1|p" "$post")"
        post_path="$(echo "$post" | sed -E "s/source(.*)index.html/\1/")"

        printf "%s\t%s\t%s\n" "$post_date" "$post_path" "$post_title"
    done
}

build_page() {
    title="$(page_title "$1")"

    sed "s/{{TITLE}}/$title/" "$header"
    cat "$1"

    if [ "$1" = "source/index.html" ]; then
        printf "<ul>\n"

        posts_list | while IFS="$tab" read -r post_date post_path post_title; do 
            printf "<li><time datetime=\"%s\">%s</time> - <a href=\"%s\">%s</a></li>\n" "$post_date" "$post_date" "$post_path" "$post_title"
        done | sort -r

        printf "</ul>\n"
    fi

    cat "$footer"
}

build_page "$1"
