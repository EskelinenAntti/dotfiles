{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Antti Eskelinen";
        email = "antti.eskelinen.dev@gmail.com";
      };
      fetch.prune = true;
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      rebase = {
        autoStash = true;
        updateRefs = true;
      };
      rerere.enabled = true;
      url."ssh://git@github.com/".insteadOf = "https://github.com/";
    };
  };
}
