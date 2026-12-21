{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    epic-games-launcher
    osu-lazer-bin
  ];
}
