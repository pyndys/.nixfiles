{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    fast-nix-gc
  ];
}
