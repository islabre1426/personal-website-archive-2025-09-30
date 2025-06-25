#!/bin/sh

set -eu

ruby_version="3.4.4"
rbenv_home="$HOME/.rbenv"
rbenv_bin="$rbenv_home/bin/rbenv"
shell="bash"

printf "Installing rbenv and ruby-build...\n"
git clone https://github.com/rbenv/rbenv.git "$rbenv_home"
git clone https://github.com/rbenv/ruby-build.git "$rbenv_home/plugins/ruby-build"

printf "\nInstalling Ruby %s...\n" "$ruby_version"
$rbenv_bin install "$ruby_version"
$rbenv_bin global "$ruby_version"

# Hook rbenv to current shell session
eval "$($rbenv_bin init - "$shell")"

printf "\nInstalling Neocities CLI...\n"
gem install neocities

printf "\nInstalling rbenv to %s...\n" "$shell"
case "$shell" in
    "bash")
        printf "\neval \"\$($rbenv_bin init - bash)\"\n" >> ~/.bashrc
        ;;
    *)
        printf "\nUnknown shell.\n"
        exit 1
        ;;
esac

printf "\nInstallation completed. Restart your shell to take effect.\n"
