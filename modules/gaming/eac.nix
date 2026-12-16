{ inputs, ... }:
{
  imports = with inputs.nix-cachyos-kernel.nixosModules; [
    cachyos-eac
    epic-eac
  ];
  cachyos-eac.enable = true;
  services.epic-eac.enable = true;

  # Binary cache for eac packages
  nix.settings.substituters = [ "https://cache.lantian.pub/lantian" ];
  nix.settings.trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];
}
