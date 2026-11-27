{ pkgs, ... }:

{
  imports = [
    ./assets
    ./modules
  ];

  home = {
    username = "tiago";
    homeDirectory = "/home/tiago";

    pointerCursor = {
      enable = true;
      gtk.enable = true;
      x11.enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };

    packages = with pkgs; [
      # Fonts
      rubik
      inter-nerdfont
      nerd-fonts.jetbrains-mono
      # CLI tools
      gnumake
      nixfmt
      lazydocker
      lazygit
      kubectl
      kubeseal
      pavucontrol
      wl-clipboard
      brightnessctl
      claude-code
      bubblewrap
      github-cli
      awscli2
      terraform
      ansible
      # Basic applications
      nautilus
      loupe
      showtime
      papers
      gnome-calculator
      gnome-calendar
      gnome-system-monitor
      # User applications
      google-chrome
      spotify
      discord
      bitwarden-desktop
      onlyoffice-desktopeditors
      vscode
      claude-desktop
      llm-agents.paperclip
      dbeaver-bin
      bruno
      postman
      obsidian
      plane-desktop
      drawio
      vlc
      gimp
      localsend
      github-desktop
      whatsapp-electron
      obs-studio
      # Screenshot tools
      grim
      slurp
      satty
    ];

    stateVersion = "26.11";
  };
}
