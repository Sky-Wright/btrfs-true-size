#!/usr/bin/env bash
set -euo pipefail

rm -f "$HOME/.local/bin/btrfs-true-size"
rm -f "$HOME/.local/bin/bts"
rm -f "$HOME/.local/share/kio/servicemenus/btrfs-true-size.desktop"

echo "Removed btrfs-true-size and its Dolphin Service Menu."
