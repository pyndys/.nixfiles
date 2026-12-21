{ inputs, ... }:
{
  hjem = {
    extraModules = [ inputs.nixcord.hjemModules.nixcord ];
    users.pyndys.programs.nixcord = {
      enable = true;
      discord.phoenix = {
        enable = true;
        patch.enable = true;
      };
    };
  };
}
