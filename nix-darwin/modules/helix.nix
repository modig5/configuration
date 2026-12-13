{ ... }: {
  programs.helix = {
    enable = true;
    defaultEditor = true;

    settings = {
      theme = "custom";

      editor = {
        line-number = "relative";
        auto-completion = true;
        bufferline = "multiple";
        color-modes = true;
        cursorline = true;
        idle-timeout = 0;
        text-width = 100;
        file-picker.hidden = false;

        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };

        statusline.mode = {
          insert = "INSERT";
          normal = "NORMAL";
          select = "SELECT";
        };

        indent-guides = {
          character = "▏";
          render = true;
        };

        whitespace = {
          characters.tab = "→";
          render.tab = "all";
        };
      };

      keys.normal.D = "extend_to_line_end";
      keys.select.D = "extend_to_line_end";
    };

    themes.custom = {
      inherits = "everforest_dark";

      "type" = "blue";
      "string" = "green";
      "comment" = "#928374";
      "constant.builtin" = "fg";
      "constant.builtin.boolean" = "fg";
      "keyword" = "keyword_red";
      "keyword.control.import" = "#8ec07c";
      "keyword.directive" = "keyword_red";
      "keyword.operator" = "keyword_red";
      "keyword.storage" = "keyword_red";
      "namespace" = "fg";
      "operator" = "#d3869b";
      "variable.builtin" = { };
      "constructor" = "fg";
      "type.enum.variant" = "fg";

      "ui.background" = { bg = "black"; };
      "ui.cursor.primary" = { fg = "black"; bg = "fg"; };
      "ui.cursorline.primary" = { bg = "current_line"; };
      "ui.cursorline.secondary" = { bg = "current_line"; };
      "ui.selection" = { bg = "selection"; };
      "ui.statusline" = { fg = "fg"; bg = "black"; };
      "ui.statusline.inactive" = { fg = "grey1"; bg = "black"; };
      "ui.statusline.normal" = { fg = "fg"; bg = "black"; modifiers = [ "bold" ]; };
      "ui.statusline.insert" = { fg = "green"; bg = "black"; modifiers = [ "bold" ]; };
      "ui.statusline.select" = { fg = "blue"; bg = "black"; modifiers = [ "bold" ]; };
      "ui.bufferline" = { fg = "grey1"; bg = "black"; };
      "ui.bufferline.active" = { fg = "fg"; bg = "black"; modifiers = [ "bold" ]; };
      "ui.window" = { fg = "bg4"; bg = "black"; };
      "ui.menu" = { fg = "fg"; bg = "black"; };
      "ui.menu.selected" = { fg = "menu_text_selected"; bg = "menu_selected"; modifiers = [ "bold" ]; };
      "ui.menu.scroll" = { fg = "menu_scroll"; bg = "black"; };

      palette = {
        black = "#000000";
        current_line = "#111111";
        selection = "#4d4c43";
        keyword_red = "#fb4934";
        menu_text_selected = "#ffffff";
        menu_selected = "#252525";
        menu_scroll = "#555555";
      };
    };

    languages = {
      language = [
        {
          name = "python";
          language-servers = [ "pyright" ];
        }
        {
          name = "rust";
          language-servers = [ "rust-analyzer" ];
        }
        {
          name = "c";
          language-servers = [ "clangd" ];
        }
        {
          name = "nix";
          language-servers = [ "nixd" ];
          formatter.command = "nixfmt";
        }
        {
          name = "java";
          language-servers = [ "jdtls" ];
          formatter.command = "google-java-format";
          formatter.args = [ "-" ];
        }
        {
          name = "gas";
          language-servers = [ "asm-lsp" ];
        }
        {
          name = "nasm";
          language-servers = [ "asm-lsp" ];
        }
      ];

      language-server = {
        rust-analyzer.command = "rust-analyzer";
        clangd.command = "clangd";
        nixd.command = "nixd";
        jdtls.command = "jdtls";
        asm-lsp.command = "asm-lsp";
      };
    };
  };
}
