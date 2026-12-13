{ pkgs, inputs, ... }: {
  system.primaryUser = "victormodig";
  networking.hostName = "M5-Pro";
  nix.enable = false;

  users.users.victormodig = {
    name = "victormodig";
    home = "/Users/victormodig";
    shell = pkgs.fish;
  };

  programs.fish.enable = true;

  environment.systemPackages = with pkgs; [
    git
    curl
    fastfetch
    wget
    ripgrep
    jq
    bat
    fzf
    jujutsu
    nerd-fonts.jetbrains-mono
    zoxide
    yazi
    zellij
    btop
    SDL2
    pyright
    rust-analyzer
    clang-tools
    nixd
    nixfmt
    rustup
    elan
    jdk
    google-java-format
    jdt-language-server
    asm-lsp
    inputs.autolith.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";
    casks = [
      "ghostty"
      "tinycast"
    ];
  };

  system.defaults = {
    dock.autohide = true;
    finder.AppleShowAllExtensions = true;
  };

  home-manager.backupFileExtension = "backup";

  home-manager.users.victormodig = { ... }: {
    imports = [
      ./modules/codex.nix
      ./modules/fish.nix
      ./modules/tmux.nix
      ./modules/ghostty.nix
      ./modules/helix.nix
    ];

    home.stateVersion = "24.05";

    programs.zoxide = {
      enable = true;
      enableFishIntegration = true;
    };

    home.sessionVariables = {
      SHELL = "${pkgs.fish}/bin/fish";
    };
  };

  system.stateVersion = 4;
  nixpkgs.hostPlatform = "aarch64-darwin";
}

