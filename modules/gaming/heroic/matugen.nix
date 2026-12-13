{ config, pkgs, ... }:
{
  programs.matugen.settings.templates.heroic = {
    input_path = pkgs.matugenTemplates.heroic;
    output_path = "${config.xdg.config.directory}/heroic/themes/matugen.css";
  };
}
