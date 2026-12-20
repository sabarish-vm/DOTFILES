{
  config,
  pkgs-stable,
  pkgs-unstable,
  nixgl,
  noctalia,
  ...
}:

{
  # Import Noctalia's Home Manager module
  imports = [
    noctalia.homeModules.default
  ];

  # 1. Replace these two lines with your actual Linux username and home folder
  home = {
    username = "sabarish";
    homeDirectory = "/home/sabarish";
    stateVersion = "26.11";
  };

  # 2. Enable desktop integration (icons, fonts, XDG paths) for non-NixOS Linux
  targets.genericLinux = {
    enable = true;
    nixGL.packages = nixgl.packages;
    nixGL.defaultWrapper = "mesa";
  };

  xdg.configFile."autostart/polkit-mate-authentication-agent-1.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=PolicyKit Authentication Agent
    Hidden=true
  '';

  # 5. Your daily CLI & Rust dev packages
  home.packages = [
    # Fresh dev tools from unstable (fixes your Neovim nil_ls issue)
    pkgs-unstable.fd
    pkgs-unstable.statix
    pkgs-unstable.zoxide
    pkgs-unstable.btop
    pkgs-unstable.nil
    pkgs-unstable.yazi
    pkgs-unstable.eza
    pkgs-unstable.clipboard-jh
    pkgs-unstable.ov
    pkgs-unstable.git-cliff
    pkgs-unstable.browsers
  ];
  programs = {

    # Let Home Manager manage itself
    home-manager.enable = true;

    # 4. Enable Noctalia and wrap its pre-built Cachix binary with nixGLIntel
    noctalia = {
      enable = true;
      package = config.lib.nixGL.wrap noctalia.packages.${pkgs-stable.stdenv.hostPlatform.system}.default;
    };

    wlr-which-key.enable = true;
    gh = {
      enable = true;
      settings = {
        git_protocol = "ssh"; # or "ssh" if you use SSH keys with GitHub
      };
    };

    # vicinae = {
    #   enable = true;
    #   package = config.lib.nixGL.wrap pkgs-unstable.vicinae;
    #   systemd = {
    #     enable = true;
    #     autoStart = true;
    #     target = "gnome-session.target";
    #   };
    # };
  };

}
