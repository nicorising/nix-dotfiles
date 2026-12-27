{ pkgs, ... }:

{
  programs.yazi = {
    enable = true;

    # flavors.gruvbox-dark = pkgs.fetchFromGitHub {
    #   owner = "bennyyip";
    #   repo = "gruvbox-dark.yazi";
    #   rev = "71b03f6a382188a37e76d9e0b94332ee7146ea9c";
    #   hash = "sha256-ctGclLIOVQIXSM+8RJL43hEx1C7ecxAgjPs7BzZHo4A=";
    # };
    # theme.flavor.dark = "gruvbox-dark";

    plugins.smart-enter.package = pkgs.yaziPlugins.smart-enter;

    keymap.mgr.prepend_keymap = [
      {
        # Open files with l as well as entering directories, like ranger
        on = "l";
        run = "plugin smart-enter";
        desc = "Enter the child directory, or open the file";
      }
    ];
  };
}
