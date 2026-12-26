{ inputs, pkgs, ... }: {
  imports = [ inputs.iets.nixosModules.default ];
  iets = {
    classic.enable = true;
    package = pkgs.iets;
  };
}
