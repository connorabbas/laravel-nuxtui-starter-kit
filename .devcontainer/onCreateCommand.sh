#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo '==> Toolchain check'
php --version
node --version
npm --version
composer --version
opencode --version

echo '==> OpenCode directories'
for directory in "$HOME/.config/opencode" "$HOME/.local/share/opencode" "$HOME/.local/state/opencode"; do
    mkdir -p "$directory"
    if [[ ! -w "$directory" ]]; then
        echo "OpenCode directory is not writable: $directory. Check host ownership and container UID/GID." >&2
        exit 1
    fi
done

echo '==> Project dependencies'
composer install --no-interaction
npm ci

echo '==> Done'
