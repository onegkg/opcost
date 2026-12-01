#!/usr/bin/env bash
set -euo pipefail

print_supported_languages() {
    echo "   - python"
    echo "   - haskell"
    echo "   - bash"
    echo "   - dotnet (aliases: csharp, fsharp)"
    echo "   - typescript (aliases: ts, javascript, js)"
}

move_mise_toml() {
    local language=$1
    if [[ -f "$config_dir/$language.toml" ]]; then
        cp "$config_dir/$language.toml" "./mise.toml"
        echo "mise.toml created, run \`mise trust && mise run init\` to run default setup steps"
    else
        echo "no $language.toml found in \"$config_dir\". Add it to use opcost for $language projects"
        exit 2
    fi
}

# confirm correct usage
if [[ $# -lt 1 ]]; then
    echo "usage $0 <language>"
    exit 2
fi

if [[ -e "./mise.toml" ]]; then
    echo "a \"mise.toml\" file already exists in this directory. If you want to override it, delete it, then rerun opcost"
    exit 2
fi

# find config directory
config_dir=""
# shellcheck disable=SC2066 # We're currently only checking one place but I want to future proof it
for candidate in "${XDG_CONFIG_HOME:-$HOME/.config}/opcost/templates"; do
    if [[ -d "$candidate" ]]; then
        config_dir="$candidate"
        break
    fi
done

if [[ -z "$config_dir" ]]; then
    echo "no config directory found; create a directory at \"${XDG_CONFIG_HOME:-$HOME/.config}/opcost/templates\" to get started"
    exit 2
fi

case "$1" in
"python") move_mise_toml "python" ;;
"haskell") move_mise_toml "haskell" ;;
"bash") move_mise_toml "bash" ;;
"dotnet" | "csharp" | "fsharp") move_mise_toml "dotnet" ;;
"typescript" | "ts" | "javascript" | "js") move_mise_toml "typescript" ;;
*)
    echo "unexpected language; supported languages are:"
    print_supported_languages
    exit 2
    ;;
esac
