#!/bin/sh
# Install ~/.config/noctalia-greeter/greeter.toml (and the wallpaper) into the greeter's folder.
# Run after every edit:  ~/scripts/greeter-apply.sh
# The greeter reads only /var/lib/noctalia-greeter/, never your home folder.
set -e
src="$HOME/.config/noctalia-greeter/greeter.toml"   # kept outside ~/.config/noctalia: Noctalia reads every .toml there
wall="$HOME/Pictures/Wallpapers/Untitled design.png"   # change this line to use another picture
dest=/var/lib/noctalia-greeter

echo "Installing greeter settings (needs your password)..."
sudo install -o greeter -g greeter -m 644 "$wall" "$dest/greeter-wallpaper.png"
sudo install -o greeter -g greeter -m 644 "$src" "$dest/greeter.toml"
# let your user look inside (not change) the folder, so the result can be checked
sudo chmod 751 "$dest"

if cmp -s "$src" "$dest/greeter.toml"; then
    echo "OK: the greeter now has your settings:"
    grep -E 'font_size|scale|path' "$dest/greeter.toml"
    echo "Log out (or reboot) to see the new greeter."
else
    echo "ERROR: installed file does not match ~/.config/noctalia-greeter/greeter.toml" >&2
    exit 1
fi
