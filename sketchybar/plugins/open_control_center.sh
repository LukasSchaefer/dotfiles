#!/usr/bin/env bash
# Opens the real macOS Control Center (wifi/bluetooth/focus/etc.) via UI
# scripting, since there's no public API for it. Needs two permissions for
# sketchybar, both of which macOS drops whenever the binary changes (e.g.
# after `brew upgrade sketchybar`):
#   - Automation -> System Events  (error -1743 if missing)
#   - Accessibility                (error -1719 if missing)
# Rather than failing silently, open the relevant Settings pane on error.

err="$(osascript -e 'tell application "System Events" to tell process "ControlCenter" to click (first menu bar item of menu bar 1 whose description is "Control Center")' 2>&1 >/dev/null)"

case "$err" in
	*-1743*) open "x-apple.systempreferences:com.apple.preference.security?Privacy_Automation" ;;
	*-1719* | *-25211*) open "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility" ;;
esac
