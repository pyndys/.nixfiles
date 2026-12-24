{ pkgs, ... }: {
  programs.zsh = {
    enable = true;
    promptInit = ''
      fpath+=("${pkgs.pure-prompt}/share/zsh/site-functions")
      autoload -U promptinit
      promptinit
      prompt pure
    '';
  };
}
