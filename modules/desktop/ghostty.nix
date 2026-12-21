{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
in
{
  hjem.users.pyndys = {
    packages = [ pkgs.ghostty ];

    programs.matugen.settings.templates.ghostty = {
      input_path = pkgs.matugenTemplates.ghostty.dux;
      output_path = "${xdg.config.directory}/ghostty/themes/matugen";
    };

    xdg.config.files."ghostty/config".text = ''
      theme = matugen
      app-notifications = false
      confirm-close-surface = false
    '';
  };
}
