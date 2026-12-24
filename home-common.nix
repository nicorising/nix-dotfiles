{ pkgs, ... }:

# Home-manager config shared between NixOS and nix-darwin hosts.
# Platform-specific bits live in home-linux.nix / home-darwin.nix.

{
  imports = [
    programs/btop.nix
    programs/direnv.nix
    programs/git.nix
    programs/kitty.nix
    programs/nixvim/nixvim.nix
    programs/ranger.nix
    programs/starship.nix
    programs/tmux.nix
    programs/zoxide.nix
  ];

  home.packages = with pkgs; [
    unstable.claude-code # Claude code
    clippy # Rust linter
    fastfetch # System information display
    fd # File finder
    ffmpeg # Image processing
    gettext # Environment variable substitution in files
    unstable.gh # GitHub CLI
    imagemagick # Image conversion
    jq # CLI JSON processor
    ncdu # Disk storage utility
    nil # Nix language server
    nixfmt # Nix formatter
    nvd # Nix version diff
    nodejs # Node.js
    unstable.osv-scanner
    unstable.oxfmt
    unstable.oxlint
    pre-commit # Git pre-commit hook manager
    ripgrep # Search tool
    unstable.ruff # Python linter/formatter
    rust-analyzer # Rust language server
    rustc # Rust compiler
    rustfmt # Rust formatter
    shfmt # Shell formatter
    unstable.terraform # Infrastructure-as-code tool
    tldr # Quick manuals
    tree-sitter # Parser generator tool
    unstable.ty # Python type checker
    unzip # Unzip utility
    unstable.uv # Python package manager
    zip # Zip file tools
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    NPM_CONFIG_PREFIX = "$HOME/.npm-global"; # Save global NPM packages in the home directory
  };

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/.npm-global/bin"
  ];

  home.shellAliases = {
    ls = "ls --color=auto";
    grep = "grep --color=auto";
  };

  programs = {
    fzf.enable = true;
  };

  # Fix warning regarding a reference to a store path without a proper context
  manual.manpages.enable = false;
}
