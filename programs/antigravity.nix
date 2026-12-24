{ pkgs, ... }:

{
  home.packages = [ pkgs.unstable.antigravity-hub ];

  programs.antigravity-cli = {
    enable = true;
    package = pkgs.unstable.antigravity-cli;
    mutableSettings = true;

    mcpServers.blender = {
      command = "uvx";
      args = [ "mcp-for-blender" ];
    };
  };
}
