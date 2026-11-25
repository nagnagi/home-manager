{ suites, lib, internal, ... }:
  internal.loadSuites lib [
    suites.develop
    suites.services.tailscale
    suites.services.sshd
  ]
