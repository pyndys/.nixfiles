{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.heroic ];

  hjem.users.pyndys.imports = [
    ./matugen.nix
  ];
}
