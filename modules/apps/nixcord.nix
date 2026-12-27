{ inputs, ... }:
{
  hjem = {
    extraModules = [ inputs.nixcord.hjemModules.nixcord ];
    users.pyndys.programs.nixcord = {
      enable = true;
      discord.phoenix = {
        enable = true;
        clientMod = "sunbird";
      };
      config.plugins.sunbird = {
        anonymise-file-names.enable = true;
        blur-nsfw.enable = true;
        call-timer.enable = true;
        clear-urls.enable = true;
        game-activity-toggle.enable = true;
        no-ads.enable = true;
        no-profile-themes.enable = true;
        no-telemetry.enable = true;
      };
    };
  };
}
