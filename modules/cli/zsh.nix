{ pkgs, ... }: {
  programs.zsh = {
    enable = true;

    shellAliases = {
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
