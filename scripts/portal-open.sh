#!/bin/bash
TEST_URL="http://neverssl.com"

RESPONSE=$(curl -s -o /tmp/portal_body.html \
  -w "%{http_code}|%{url_effective}" \
  -L --max-time 8 "$TEST_URL")

HTTP_CODE="${RESPONSE%%|*}"
FINAL_URL="${RESPONSE##*|}"

# neverssl should land on itself — if we got redirected elsewhere, it's a portal
if [[ "$FINAL_URL" == *"neverssl.com"* ]]; then
  notify-send "WiFi" "Connected — no portal detected." -i network-wireless -t 4000
  exit 0
fi

PORTAL_URL="$FINAL_URL"

if [ -z "$PORTAL_URL" ]; then
  GW=$(ip route show default | awk '/default/ {print $3; exit}')
  PORTAL_URL="http://$GW"
fi

ACTION=$(dunstify \
  "⚠ Captive Portal Detected" \
  "Tap below to open the login page." \
  -i network-wireless-acquiring \
  -u critical \
  -t 0 \
  -A "open,Open Portal")

if [ "$ACTION" = "open" ]; then
  for BROWSER in xdg-open firefox chromium brave; do
    if command -v "$BROWSER" &>/dev/null; then
      WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-wayland-0}" \
        GDK_BACKEND=wayland \
        $BROWSER "$PORTAL_URL" &
      break
    fi
  done
fi
