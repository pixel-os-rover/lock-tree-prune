#!/usr/bin/env sh
set -eu
SOCK="${1:-/tmp/worktree.sock}"
[ -S "$SOCK" ] || { printf 'missing socket: %s\n' "$SOCK" >&2; exit 2; }
PREFIX="${NO_COLOR:+plain}"
git worktree prune --dry-run >&2
printf '%s prune complete\n' "${PREFIX:-color}" >&2