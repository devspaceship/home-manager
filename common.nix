{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (import ./lib.nix { inherit config; }) configSymlink;
  personalSkills = lib.filterAttrs (
    name: type:
    type == "directory" && builtins.pathExists (./dotfiles/agents/skills + "/${name}/SKILL.md")
  ) (builtins.readDir ./dotfiles/agents/skills);
  # Claude Code only reads ~/.claude/skills, so link each skill there too.
  skillLinks = lib.concatMapAttrs (name: _: {
    ".agents/skills/${name}" = configSymlink "agents/skills/${name}";
    ".claude/skills/${name}" = configSymlink "agents/skills/${name}";
  }) personalSkills;
in
{
  nixpkgs.config.allowUnfree = true;

  home = {
    stateVersion = "24.11";

    packages = with pkgs; [
      bat
      btop
      cmatrix
      curl
      eza
      fastfetch
      fd
      file
      fzf
      gh
      # gimp2
      git
      hex
      imagemagick
      just
      jq
      kubectl
      lazygit
      libertinus # font
      lsof
      neovim
      nerd-fonts.fira-code
      nmap
      opentofu
      podman-compose
      pre-commit
      quien
      ripgrep
      skim
      starship
      tldr
      tmux
      tree
      tree-sitter
      tuicr
      unzip
      wget
      xz
      yazi
      # zathura
      zellij
      zsh
      # Nushell
      carapace
      fnm
      nushell
    ];

    file = {
      ".env_bootstrap" = configSymlink "scripts/env_bootstrap";
      ".zsh_helpers" = configSymlink "zsh/zsh_helpers";
      ".zshrc" = configSymlink "zsh/zshrc";
      ".config/btop/btop.conf" = configSymlink "btop/btop.conf";
      ".config/carapace/choices/opencode" = configSymlink "carapace/choices/opencode";
      ".config/containers/containers.conf" = configSymlink "containers/containers.conf";
      ".config/git/config" = configSymlink "git/conf";
      ".config/nushell/config.nu" = configSymlink "nushell/config.nu";
      ".config/nushell/env.nu" = configSymlink "nushell/env.nu";
      ".config/kitty" = configSymlink "kitty";
      ".config/nvim" = configSymlink "nvim";
      ".claude/settings.json" = configSymlink "claude/settings.json";
      ".config/opencode/AGENTS.md" = configSymlink "opencode/AGENTS.md";
      ".config/opencode/agents" = configSymlink "opencode/agents";
      ".config/opencode/commands" = configSymlink "opencode/commands";
      ".config/opencode/plugins" = configSymlink "opencode/plugins";
      ".config/opencode/opencode.jsonc" = configSymlink "opencode/opencode.jsonc";
      ".config/opencode/cli.json" = configSymlink "opencode/cli.json";
      ".config/lazygit/config.yml" = configSymlink "lazygit/config.yml";
      ".config/starship.toml" = configSymlink "starship/starship.toml";
      ".config/tmux/tmux.conf" = configSymlink "tmux/tmux.conf";
      ".config/tmux/tmux.conf.local" = configSymlink "tmux/tmux.conf.local";
      ".config/tuicr/config.toml" = configSymlink "tuicr/config.toml";
      ".config/yazi/vfs.toml" = configSymlink "yazi/vfs.toml";
      ".config/zellij" = configSymlink "zellij";
    }
    // skillLinks;

    sessionVariables = {
      EDITOR = "nvim";
    };
  };

  nix.package = pkgs.nix;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.home-manager.enable = true;

  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
  };
}
