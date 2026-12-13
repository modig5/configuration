{ ... }: {
  home.file = {
    ".codex/hooks.json".source = ./codex/hooks.json;
    ".config/scripts/codex-tmux-status.sh".source = ./codex/codex-tmux-status.sh;
    ".config/scripts/agent-prompt-title.sh".source = ./codex/agent-prompt-title.sh;
  };

  programs.fish.functions.codex = {
    wraps = "codex";
    body = ''
      # Use the current pane's environment for interactive Codex hooks.
      if test -n "$TMUX"; and test -n "$TMUX_PANE"
        if not set -q argv[1]
          command codex --no-daemon
          return $status
        end

        if test "$argv[1]" = resume; and not contains -- --no-daemon $argv; and not contains -- --remote $argv; and not string match -q -- '--remote=*' $argv
          command codex resume --no-daemon $argv[2..]
          return $status
        end
      end
      command codex $argv
    '';
  };
}
