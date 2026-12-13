{ ... }: {
  programs.tmux = {
    enable = true;
    mouse = true;
    baseIndex = 1;
    prefix = "C-Space";
    historyLimit = 5000;
    keyMode = "vi";
    extraConfig = ''
      unbind r
      bind r source-file ~/.config/tmux/tmux.conf
      bind b display-popup -w 80% -h 80% -E "btop"
      unbind C-b
      bind-key C-Space send-prefix
      bind g run-shell "~/.config/scripts/open-github.sh"
      bind -r k select-pane -U
      bind -r j select-pane -D
      bind -r h select-pane -L
      bind -r l select-pane -R
      set -g status-position top
      set -g status-justify absolute-centre
      set -g status-style "bg=#000000"
      set -g status-left "#S"
      set -g status-left-length 20
      set -g status-right ""
      set -g status-interval 5
      set -g set-titles on
      set -g set-titles-string '#{?@codex_prompt_title,#{@codex_prompt_title},#S:#I:#W}'
      set -g window-status-separator ""
      set -g window-status-current-style "fg=colour255,bg=#000000,bold"
      # Use the window-local color set by Codex hooks, with white as the default.
      set -g window-status-format '#[default]#[fg=#{?@codex_tab_color,#{@codex_tab_color},white}] #I:#W#{?window_flags,#{window_flags},} #[default]'
      set -g window-status-current-format '#[default]#[fg=#{?@codex_tab_color,#{@codex_tab_color},white}] #I:#W#{?window_flags,#{window_flags},} #[default]'
    '';
  };
}
