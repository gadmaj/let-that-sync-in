#!/usr/bin/env bash
# install.sh [laptop-a|surface]: put fl-sync in place on this laptop.
# Pass a name the first time to pick that laptop's config; later runs keep it.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)

mkdir -p ~/.local/bin ~/.config/fl-sync ~/.local/share/applications
for f in fl-sync fl-sync-tui fl-launch fl-bottle-backup; do
    chmod 755 "$here/$f"
    ln -sf "$here/$f" ~/.local/bin/"$f"
done
cp "$here/filters.txt" "$here/filters-data.txt" ~/.config/fl-sync/
if [ -n "${1:-}" ]; then
    cp "$here/config.$1" ~/.config/fl-sync/config
fi
if [ ! -f ~/.config/fl-sync/config ]; then
    echo "no config yet: run  install.sh laptop-a  or  install.sh surface" >&2
    exit 1
fi

cat > ~/.local/share/applications/fl-studio-synced.desktop <<DESKTOP
[Desktop Entry]
Type=Application
Name=FL Studio (synced)
Comment=Sync with Google Drive, open FL Studio, sync back when it closes
Exec=$HOME/.local/bin/fl-launch
Icon=audio-x-generic
Terminal=false
Categories=AudioVideo;Audio;
DESKTOP
update-desktop-database ~/.local/share/applications 2>/dev/null || true
echo "fl-sync installed. Try: fl-sync status"
