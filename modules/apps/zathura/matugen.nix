{ pkgs, config, ... }:
{
  programs.matugen.settings.templates.zathura = {
    input_path = pkgs.matugenTemplates.zathura.noctalia;
    output_path = "${config.xdg.config.directory}/zathura/zathurarc";
  };
}
