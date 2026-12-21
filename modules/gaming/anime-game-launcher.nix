{ inputs, ... }: {
  imports = [ inputs.aagl.nixosModules.default ];
  programs.anime-game-launcher = {
    enable = true;
  };

  aagl.enableNixpkgsReleaseBranchCheck = false;

  nix.settings = {
    substituters = [ "https://ezkea.cachix.org" ];
    trusted-public-keys = [ "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI=" ];
  };
}
