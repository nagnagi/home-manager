{ pkgs, suites, lib, ... }: {
  home.username = "nag";
  home.homeDirectory = "/home/nag";
  home.stateVersion = "26.05";

  imports = lib.flatten [
    suites.generic-linux.home
    suites.develop.home
    suites.vimextra.home
    suites.browser.home
  ];

  home.sessionVariables = {
    EMACS_FONT = "Plemol JP ConsoleNF 12";
  };

  programs.firefox.package = null;
  programs.chromium.package = null;
}
