{ pkgs, ... }:

{
  programs.yazi = {
    enable = true;

    flavors.gruvbox-dark = pkgs.fetchFromGitHub {
      owner = "bennyyip";
      repo = "gruvbox-dark.yazi";
      rev = "71b03f6a382188a37e76d9e0b94332ee7146ea9c";
      hash = "sha256-ctGclLIOVQIXSM+8RJL43hEx1C7ecxAgjPs7BzZHo4A=";
    };
    theme.flavor.dark = "gruvbox-dark";

    plugins = {
      git = {
        package = pkgs.yaziPlugins.git;
        setup = true;
      };
      starship = {
        package = pkgs.yaziPlugins.starship;
        setup = true;
      };
    };

    settings.plugin.prepend_fetchers = [
      {
        url = "*";
        run = "git";
        group = "git";
      }
      {
        url = "*/";
        run = "git";
        group = "git";
      }
    ];

    keymap.mgr.prepend_keymap = [
      {
        on = [
          "g"
          "d"
        ];
        run = "cd ~/downloads";
        desc = "Go to ~/downloads";
      }
      {
        on = [
          "g"
          "c"
        ];
        run = "cd ~/.dotfiles";
        desc = "Go to ~/.dotfiles";
      }
    ];
  };
}
