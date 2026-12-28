{ pkgs, ... }: {
  programs.zsh = {
    enable = true;

    shellAliases = {
      cat = "bat";
      du = "dust";
      py = "python";
      vi = "hx";
    };

    promptInit = ''
      fpath+=("${pkgs.pure-prompt}/share/zsh/site-functions")
      autoload -U promptinit
      promptinit
      prompt pure
    '';
  };
}
