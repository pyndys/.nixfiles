{
  programs.fzf = {
    fuzzyCompletion = true;
    keybindings = true;
  };

  environment.sessionVariables.FZF_DEFAULT_OPTS = "--color=16";
}
