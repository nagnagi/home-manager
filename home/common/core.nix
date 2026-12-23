{ pkgs, ... }: {
  programs.home-manager = {
    enable = true;
  };
  programs.git = {
    enable = true;
    lfs = {
      enable = true;
    };
    settings.user = {
      name = "nagnagi";
      email = "nag.nagipon@gmail.com";
    };
  };
  systemd.user.sessionVariables = {
    PATH = "$HOME/.nix-profile/bin:$PATH";
  };
}
