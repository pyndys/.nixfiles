{ inputs, ... }:
{
  imports = with inputs.nix-cachyos-kernel.nixosModules; [
    cachyos-eac
    epic-eac
  ];
  cachyos-eac.enable = true;
  services.epic-eac.enable = true;
}
