#!/usr/bin/env bash
# Wifi: icon-only, hidden when disconnected. SSID is redacted by macOS since
# Sonoma unless sketchybar has Location permission, so personal hotspots are
# detected heuristically instead:
#   - iPhone Personal Hotspot always hands out 172.20.10.0/28 (router .1)
#   - Android tethering tags the DHCP lease with vendor option "ANDROID_METERED"

source "$CONFIG_DIR/colors.sh"

WIFI_IFACE="${WIFI_IFACE:-en0}"

if [[ -z "$(ipconfig getifaddr "$WIFI_IFACE" 2>/dev/null)" ]]; then
	sketchybar --set "$NAME" drawing=off
	exit 0
fi

packet="$(ipconfig getpacket "$WIFI_IFACE" 2>/dev/null)"
router="$(awk -F'[{}]' '/^router/ { split($2, r, ","); print r[1] }' <<<"$packet")"

if [[ "$router" == 172.20.10.* ]] || grep -q "ANDROID_METERED" <<<"$packet"; then
	icon="$ICON_HOTSPOT"
else
	icon="$ICON_WIFI_ON"
fi

sketchybar --set "$NAME" drawing=on icon="$icon" icon.color="$LABEL_COLOR"
