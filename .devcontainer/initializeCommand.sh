#!/usr/bin/env bash
set -euo pipefail

if [[ ! -d "$HOME/.ssh" ]]; then
    echo "Missing $HOME/.ssh; set up SSH on the host before creating the dev container." >&2
    exit 1
fi

if [[ ! -f "$HOME/.gitconfig" ]]; then
    echo "Missing $HOME/.gitconfig; configure Git on the host before creating the dev container." >&2
    exit 1
fi

mkdir -p \
    "$HOME/.npm" \
    "$HOME/.config/opencode" \
    "$HOME/.local/share/opencode" \
    "$HOME/.local/state/opencode"
