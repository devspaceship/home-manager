{ pkgs, ... }:
{
  home = {
    username = "devspaceship";
    homeDirectory = "/Users/devspaceship";

    packages = with pkgs; [
      _1password-cli
      awscli2
      bun
      # nodejs_25
      kanata
    ];
  };
}
