#!/usr/bin/env bash
#
# Migrate previously installed dotfiles before Stow and the JSON merge run.

set -euo pipefail

project_root="$(cd "$(dirname "$0")"; pwd)"

echo "Migrating dot-files to Stow-managed layout..."

# 1. Remove old hardlinked bin scripts (previously created by link_configs.sh)
for f in "$project_root"/bin/bin/*; do
    name=$(basename "$f")
    target="$HOME/bin/$name"
    if [ -f "$target" ] && [ ! -L "$target" ]; then
        echo "  Removing old hardlink: ~/bin/$name"
        rm "$target"
    fi
done

# 2. Remove plain files under managed config directories so Stow can symlink them
for package in claude codex; do
    config_dir="$project_root/$package/dot-$package"
    [ -d "$config_dir" ] || continue

    while IFS= read -r f; do
        rel="${f#"$config_dir/"}"
        target="$HOME/.$package/$rel"
        if [ -f "$target" ] && [ ! -L "$target" ]; then
            echo "  Removing plain file: ~/.$package/$rel"
            rm "$target"
        fi
    done < <(find "$config_dir" -type f)
done

# 3. Retire the directory-based Codex notifier from previously merged configs.
if [[ -f "$HOME/.codex/hooks.json" ]]; then
    hooks_file=$(realpath "$HOME/.codex/hooks.json")
    hooks_tmp=$(mktemp "$hooks_file.tmp.XXXXXX")
    trap 'rm -f "$hooks_tmp"' EXIT
    cp -p "$hooks_file" "$hooks_tmp"
    jq -f "$project_root/merged/remove-codex-tmux-hooks.jq" "$hooks_file" > "$hooks_tmp"
    if [[ -s "$hooks_tmp" ]]; then
        cp -p "$hooks_file" "$hooks_file.bak"
        mv "$hooks_tmp" "$hooks_file"
        echo "  Removed old tmux attention hooks from ~/.codex/hooks.json"
    fi
fi

echo "Migration complete."
