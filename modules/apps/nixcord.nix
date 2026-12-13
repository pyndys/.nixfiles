{ inputs, ... }:
{
  hjem = {
    extraModules = [ inputs.nixcord.hjemModules.nixcord ];
    users.pyndys.programs.nixcord = {
      enable = true;
      discord = {
        enable = false;
        phoenix = {
          enable = true;
          patch.enable = true;
        };
      };
    };
  };
}
