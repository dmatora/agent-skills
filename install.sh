#!/usr/bin/env bash
# Install links without replacing existing files or configuration.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills_dir="$repo_dir/skills"
codex_home="${CODEX_HOME:-$HOME/.codex}"
codex_skill_root="$codex_home/skills"

link_if_available() {
    local source="$1" target="$2"
    if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
        echo "Already linked: $target"
    elif [ -e "$target" ] || [ -L "$target" ]; then
        echo "Skipped existing path: $target" >&2
    else
        ln -s "$source" "$target"
        echo "Linked: $target"
    fi
}

mkdir -p "$codex_skill_root"

for skill_dir in "$skills_dir"/*; do
    [ -d "$skill_dir" ] || continue
    [ -f "$skill_dir/SKILL.md" ] || continue

    skill_name="$(basename "$skill_dir")"
    link_if_available "$skill_dir" "$codex_skill_root/$skill_name"
done
