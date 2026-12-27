{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ## CLI tools
    android-tools
    aria2
    dust
    microfetch
    nix-auth
    nix-melt
    speedtest-go
    tree

    ## Dev
    markdown-oxide
    nil
    nixfmt-rs
    python3
    ruff
  ];
}
