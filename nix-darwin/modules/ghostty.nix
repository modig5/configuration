{ ... }: {
  home.file."Library/Application Support/com.mitchellh.ghostty/config".text = ''
    # Everforest dark medium, based on https://github.com/sainnhe/everforest.
    background = #000000
    foreground = #d3c6aa
    cursor-color = #d3c6aa
    selection-background = #4d4c43
    selection-foreground = #d3c6aa
    palette = 0=#343f44
    palette = 1=#e67e80
    palette = 2=#a7c080
    palette = 3=#dbbc7f
    palette = 4=#7fbbb3
    palette = 5=#d699b6
    palette = 6=#83c092
    palette = 7=#d3c6aa
    palette = 8=#859289
    palette = 9=#e67e80
    palette = 10=#a7c080
    palette = 11=#dbbc7f
    palette = 12=#7fbbb3
    palette = 13=#d699b6
    palette = 14=#83c092
    palette = 15=#d3c6aa

    font-family = JetBrainsMono Nerd Font
    font-size = 20
    gtk-titlebar = false
    confirm-close-surface = false
    window-save-state = always
    macos-titlebar-style = hidden
    maximize = true
    window-padding-x = 8
    window-padding-y = 8
    mouse-hide-while-typing = true
    quit-after-last-window-closed = true
    keybind = ctrl+shift+w=close_surface
    keybind = ctrl+t=new_tab
    keybind = ctrl+tab=next_tab
    keybind = ctrl+shift+n=new_window
    keybind = ctrl+shift+o=ignore
  '';
}
