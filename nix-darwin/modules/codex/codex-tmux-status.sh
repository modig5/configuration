#!/bin/bash

state=${1:-}
if [[ $state == done ]]; then
    printf '{}\n'
fi

pane=${TMUX_PANE:-}
[[ -n ${TMUX:-} && $pane =~ ^%[0-9]+$ ]] || exit 0

if [[ $state == start ]]; then
    tmux set-option -w -t "$pane" @codex_tab_turn "" \; \
        set-option -w -t "$pane" @codex_tab_color white \; \
        set-option -pu -t "$pane" @codex_prompt_title 2>/dev/null || true
    exit 0
fi

turn=$(jq -er '.turn_id | strings' 2>/dev/null) || exit 0
[[ $turn =~ ^[[:alnum:]_-]+$ ]] || exit 0

# Test and update in the same tmux command so late events cannot repaint a newer turn.
same_turn="#{==:#{@codex_tab_turn},$turn}"
case "$state" in
    running)
        tmux set-option -w -t "$pane" @codex_tab_turn "$turn" \; \
            set-option -w -t "$pane" @codex_tab_color yellow
        ;;
    done)
        tmux if-shell -F -t "$pane" "#{&&:$same_turn,#{==:#{@codex_tab_color},yellow}}" \
            "set-option -w -t $pane @codex_tab_color green"
        ;;
    interrupted)
        tmux if-shell -F -t "$pane" "$same_turn" \
            "set-option -w -t $pane @codex_tab_color red"
        ;;
esac >/dev/null 2>&1
exit 0
