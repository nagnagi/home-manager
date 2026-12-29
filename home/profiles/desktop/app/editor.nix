{ pkgs, ... }: {
  programs.emacs = {
    enable = true;
  };
  home.sessionVariables = {
    EMACS_FONT = "Plemol JP ConsoleNF 12";
  };
}
