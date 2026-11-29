#!/usr/bin/env bash
# Install the `ports` command and its data file into your home directory.

set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/network-ports-cheatsheet"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$DATA_DIR" "$BIN_DIR"
install -m 0644 "$REPO/PORTS.txt" "$DATA_DIR/PORTS.txt"
install -m 0755 "$REPO/bin/ports" "$BIN_DIR/ports"

printf 'Installed:\n  %s\n  %s\n\n' "$BIN_DIR/ports" "$DATA_DIR/PORTS.txt"

case ":$PATH:" in
    *":$BIN_DIR:"*)
        printf 'Try it: ports -h\n'
        ;;
    *)
        printf '%s is not on your PATH. Add this to ~/.profile and open a new terminal:\n' "$BIN_DIR"
        printf '\n  export PATH="$HOME/.local/bin:$PATH"\n\n'
        ;;
esac
