{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
in
{
  environment.systemPackages = [ pkgs.opencode ];

  hjem.users.pyndys.programs.matugen.settings.templates.opencode = {
    input_path = pkgs.matugenTemplates.opencode;
    output_path = "${xdg.config.directory}/opencode/themes/matugen.json";
  };
}
