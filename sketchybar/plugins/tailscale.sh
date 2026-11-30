#!/usr/bin/env bash
# Tailscale connected/disconnected, via the official CLI's `status --json`
# (~40ms, so cheap to poll). Icon is the :tailscale: glyph from
# sketchybar-app-font; color carries the state. Hidden if the CLI is missing.

source "$CONFIG_DIR/colors.sh"

TS="$(command -v tailscale || echo /Applications/Tailscale.app/Contents/MacOS/Tailscale)"
if [[ ! -x "$TS" ]]; then
	sketchybar --set "$NAME" drawing=off
	exit 0
fi

state="$("$TS" status --json 2>/dev/null | grep -m1 -Eo '"BackendState": *"[A-Za-z]+"' | grep -Eo '[A-Za-z]+"$' | tr -d '"')"

case "$state" in
	Running) color="$GREEN" ;;
	Starting) color="$YELLOW" ;;
	*) color="$RED" ;; # Stopped, NeedsLogin, NoState, or app not running
esac

sketchybar --set "$NAME" drawing=on icon.color="$color"
