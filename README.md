# btrfs-true-size

A lightweight right-click **True Btrfs Size** integration for **KDE Plasma 6 / Dolphin** and the terminal.

> **Platform Support:** Currently built and tested for **Arch-based distros** (Arch, CachyOS, EndeavourOS, etc.) on **KDE Plasma 6 (Dolphin)** only. Support for GNOME Files (Nautilus), Nemo, and Thunar is planned.

## Why?

When using Btrfs transparent compression (e.g., `compress-force=zstd:3`), file managers like Dolphin—and standard tools like `du`—only show the **uncompressed (logical)** size of files and folders. Standard POSIX `stat()` doesn't expose Btrfs compressed extent sizes, so a 17 GiB folder compressed down to 6.9 GiB still displays as 17 GiB.

`btrfs-true-size` wraps [`compsize`](https://github.com/kilobyte/compsize) behind a clean, aligned GUI popup (and CLI readout) showing:

- **File Size (Uncompressed)**
- **True Disk Usage (Btrfs)** + compression percentage
- **Space Saved**

## Requirements (Arch / CachyOS / KDE Plasma 6)

- `compsize`
- `kdialog`
- `python` (Python 3)

## Installation (Arch-based distros)

```bash
git clone https://github.com/Sky-Wright/btrfs-true-size.git
cd btrfs-true-size
./install.sh
```

`install.sh` will:
1. Check for `compsize`, `kdialog`, and `python3` (and offer to install any missing packages via `pacman`).
2. Install the script to `~/.local/bin/btrfs-true-size` and the shorthand symlink `~/.local/bin/bts`.
3. Install the Dolphin Service Menu to `~/.local/share/kio/servicemenus/btrfs-true-size.desktop`.

Reopen Dolphin if it was already running, then **right-click any file or folder → True Btrfs Size**.

### Optional: Zero Password Prompts

`compsize` requires root privileges to read Btrfs extent trees. By default, `btrfs-true-size` uses passwordless `sudo -n` if configured, and falls back to KDE's `pkexec` polkit dialog otherwise.

To allow `compsize` specifically to run without a password prompt for users in the `wheel` group:

```bash
echo '%wheel ALL=(root) NOPASSWD: /usr/bin/compsize' | sudo tee /etc/sudoers.d/compsize
sudo chmod 440 /etc/sudoers.d/compsize
```

## CLI Usage

```bash
bts                     # check current directory (.)
bts /path/to/folder     # check a specific file or folder
btrfs-true-size /path   # full command name also works
```

Example output:
```text
ZomboidServer
────────────────────────────────────
File Size (Uncompressed):  17.20 GiB
True Disk Usage (Btrfs):   6.92 GiB  (40%)
Space Saved:               10.28 GiB
```

## Uninstall

```bash
./uninstall.sh
```

## Roadmap

- Support for GNOME Files (Nautilus), Nemo, and Thunar (`zenity` fallback dialog)
- Optional breakdown by compression algorithm (`zstd`, `lzo`, `zlib`, `none`)

## License

MIT
