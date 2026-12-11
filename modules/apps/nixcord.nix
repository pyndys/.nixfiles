{ inputs, ... }:
{
  imports = [ inputs.nixcord.nixosModules.nixcord ];

  programs.nixcord = {
    enable = true;
    discord = {
      enable = false;
      phoenix = {
        enable = true;
        patch.enable = true;
      };
    };
  };
}
