{ suites, lib, internal, ... }:
  internal.loadSuites lib [
    suites.sway
    suites.develop
    suites.services.flatpak
    suites.services.tailscale
    suites.apps
  ]
