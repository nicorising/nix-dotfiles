{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    lfs.enable = true;

    settings = {
      init.defaultBranch = "main";
      branch.autoSetupMerge = "simple";
      push.autoSetupRemote = true;
      rebase.autosquash = true;

      user = {
        name = "Nico Rising";
        email = "nico@nicoris.ing";
      };

      alias = {
        lg = "log --graph --oneline";
        pfwl = "push --force-with-lease";
        hash = "rev-parse --short HEAD";

        # List last branches
        h = ''
          !f() {
            n=''${1:-10}
            i=0
            while [ $i -lt $n ]; do
              i=$((i + 1))
              ref=$(git rev-parse --symbolic-full-name @{-$i} 2> /dev/null) || break
              printf "@{-%d} %s\n" "$i" "$ref"
            done
          }
          f'';
      };
    };

    signing = {
      format = "ssh";
      key = "~/.ssh/git_ed25519.pub";
      signByDefault = true;
    };

  };

  home.packages = [ pkgs.git-absorb ];
}
