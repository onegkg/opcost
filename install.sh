#!/usr/bin/env bash

# ln -s <src> <dest>

ln -s "$(realpath ./opcost)" "/$HOME/.local/bin/opcost"

echo "created symlink in /$HOME/.local/bin/"

case ":$PATH:" in
*":$HOME/.local/bin"*) ;;
*)
    echo "$HOME/.local/bin isn't on your path. In order to use opcost, you'll need to add it or manually install opcost to another location"
    echo "in bash that looks like adding "
    # shellcheck disable=SC2016 # Giving instructions to copy paste so we shouldn't be expanding variables
    echo '  export PATH="$HOME/.local/bin:$PATH"'
    echo "to your .bashrc"
    ;;
esac

config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/opcost/templates"

# create config directory (and parents) if necessary and copy templates not already present there
mkdir -p "$config_dir" && cp -an "./templates/." "$config_dir"

echo "created default configuration directory in '$config_dir'"
