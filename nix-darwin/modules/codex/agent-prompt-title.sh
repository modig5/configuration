#!/bin/bash

title=$(jq -er '
    .prompt | strings
    | gsub("[\u0000-\u001f\u007f-\u009f]"; " ")
    | gsub("[[:space:]]+"; " ")
    | sub("^ "; "") | sub(" $"; "")
    | .[:80]
    | select(length > 0)
' 2>/dev/null) || exit 0

if [[ -n ${TMUX:-} ]]; then
    pane=${TMUX_PANE:-}
    [[ $pane =~ ^%[0-9]+$ ]] || exit 0
    tmux set-option -p -t "$pane" -- @codex_prompt_title "$title" >/dev/null 2>&1 || true
else
    { printf '\033]0;%s\007' "$title" >/dev/tty; } 2>/dev/null || true
fi
