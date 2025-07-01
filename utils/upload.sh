#!/bin/sh

set -eu

die() {
    printf "%s: Error: %s\n" "$(basename "$0")" "$1"
    exit 1
}

command_exist() {
    if ! command -v "$1" > /dev/null; then
        die "$1 not found. Please make sure $1 is installed."
    fi
}

command_exist curl

ENV_FILE="./.env"

if [ -f "$ENV_FILE" ]; then
    . "$ENV_FILE"
else
    die ".env not found"
fi

if [ -z "$USER" ] || [ -z "$PASS" ]; then
    die "USER or PASS is not set in .env"
fi

AUTH="${USER}:${PASS}"
UPLOAD_URL="https://neocities.org/api/upload"

BUILD_PATH="build"
BUILD="$(find "$BUILD_PATH" -type f)"

for path in $BUILD; do
    name="$(echo "$path" | sed "s|build||")"
    curl_args="-s -u \"$AUTH\" -F \"${name}=@${path}\" \"$UPLOAD_URL\""

    printf "Uploading %s to Neocities...\n" "$path"
    curl $curl_args
done
