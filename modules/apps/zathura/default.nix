{ pkgs, ... }:
{
  environment.systemPackages = [ pkgs.zathura ];

  hjem.users.pyndys.imports = [
    ./matugen.nix
  ];
}
