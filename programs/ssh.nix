{
  programs.ssh = {
    enable = true;

    settings = {
      "nicoris.ing" = {
        HostName = "nicoris.ing";
        User = "nico";
        IdentityFile = "~/.ssh/nicorising_ed25519";
        IdentitiesOnly = true;
      };

      "github.com gitlab.com" = {
        User = "git";
        IdentityFile = "~/.ssh/git_ed25519";
        IdentitiesOnly = true;
      };
    };

    enableDefaultConfig = false;
  };
}
