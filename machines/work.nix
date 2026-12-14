{ pkgs, ... }:
{
  home = {
    username = "thomas";
    homeDirectory = "/Users/thomas";

    packages = with pkgs; [
      act
      # Docker-compatible CLI for tools that call `docker` directly (shell aliases don't apply to them).
      (writeShellScriptBin "docker" ''exec /opt/podman/bin/podman "$@"'')
    ];
  };
}
