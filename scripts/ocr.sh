#!/bin/sh
# Select a screen region, read its text (English + Turkish), copy it to the clipboard.
# Bound to SUPER+SHIFT+V in ~/.config/hypr/hyprland.lua. Needs: grim, slurp, tesseract, wl-copy.
# Optional: pass a language list, e.g.  ocr.sh eng   or   ocr.sh eng+tur+rus
lang="${1:-eng+tur}"

region=$(slurp) || exit 0          # Escape = cancel quietly
text=$(grim -g "$region" - | tesseract - - -l "$lang" --psm 6 2>/dev/null | sed -e 's/[[:space:]]*$//' -e '/./,$!d')

if [ -n "$text" ]; then
    printf '%s' "$text" | wl-copy
    notify-send -t 2500 "OCR: copied" "$(printf '%s' "$text" | head -c 120)"
else
    notify-send -t 2500 "OCR" "No text found"
fi
