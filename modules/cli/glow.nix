{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
in
{
  hjem.users.pyndys = {
    packages = [ pkgs.glow ];

    programs.matugen.settings.templates.glow = {
      input_path = pkgs.matugenTemplates.glow;
      output_path = "${xdg.config.directory}/glow/matugen.json";
    };

    xdg.config.files."glow/glow.yml".source = (pkgs.formats.yaml { }).generate "glow_config.yml" {
      style = "${xdg.config.directory}/glow/matugen.json";
      showLineNumbers = true;
    };
  };
}
