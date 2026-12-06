#!/bin/bash
set -e

key=${1:?Usage: $0 'KEY'}
echo "Key is: ${key}";

outer=$(xdotool search --name '^Spread Sheet$' | head -n 1)

xterm=
for _ in {1..5}; do
    xterm=$(xdotool search --name '^SpreadSheet$' 2>/dev/null | head -n 1 || true)
    if [[ -n "$xterm" ]] && [[ "$(xdotool getwindowname "$xterm" 2>/dev/null || true)" == "SpreadSheet" ]]; then
        break
    fi
    xterm=
    sleep 0.1
done

if [[ -z "$xterm" ]]; then
    echo "Could not find a live SpreadSheet window" >&2
    exit 1
fi

printf 'outer=%s xterm=%s\n' "$outer" "$xterm" >&2

xdotool windowactivate --sync "$outer"
xdotool windowfocus --sync "$xterm"
xdotool getwindowfocus getwindowname
xdotool key --clearmodifiers "$key"

if [ "$key" != "q" ];then
	sleep 0.2  # Give the embedded app time to process the key
	xdotool windowactivate --sync "$outer"
fi
