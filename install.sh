#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
MENU_DIR="$HOME/.local/share/kio/servicemenus"
BIN_PATH="$BIN_DIR/btrfs-true-size"
DESKTOP_PATH="$MENU_DIR/btrfs-true-size.desktop"

echo "==> Checking dependencies..."
MISSING=()
command -v python3  >/dev/null 2>&1 || MISSING+=(python)
command -v compsize >/dev/null 2>&1 || MISSING+=(compsize)
command -v kdialog  >/dev/null 2>&1 || MISSING+=(kdialog)

if [ "${#MISSING[@]}" -gt 0 ]; then
    echo "Missing packages: ${MISSING[*]}"
    if command -v pacman >/dev/null 2>&1; then
        read -r -p "Install them now with sudo pacman -S --needed ${MISSING[*]}? [Y/n] " ans
        if [[ -z "$ans" || "$ans" =~ ^[Yy]$ ]]; then
            sudo pacman -S --needed "${MISSING[@]}"
        else
            echo "Please install: ${MISSING[*]} and re-run ./install.sh"
            exit 1
        fi
    else
        echo "Please install the following packages using your distro's package manager: ${MISSING[*]}"
        exit 1
    fi
fi

echo "==> Installing btrfs-true-size to $BIN_PATH (with shorthand symlink 'bts')"
mkdir -p "$BIN_DIR" "$MENU_DIR"
install -m 755 "$SCRIPT_DIR/btrfs-true-size" "$BIN_PATH"
ln -sf "$BIN_PATH" "$BIN_DIR/bts"

echo "==> Installing KDE Dolphin Service Menu to $DESKTOP_PATH"
sed "s|@BIN_PATH@|$BIN_PATH|g" "$SCRIPT_DIR/btrfs-true-size.desktop" > "$DESKTOP_PATH"
chmod 755 "$DESKTOP_PATH"

echo
echo "Done! Reopen Dolphin if it is already running, then right-click any file or folder -> 'True Btrfs Size'."
echo
echo "Optional (zero password prompts for compsize only):"
echo "  echo '%wheel ALL=(root) NOPASSWD: /usr/bin/compsize' | sudo tee /etc/sudoers.d/compsize"
echo "  sudo chmod 440 /etc/sudoers.d/compsize"
