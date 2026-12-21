{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
in
{
  environment.systemPackages = [ pkgs.zathura ];

  hjem.users.pyndys.programs.matugen.settings.templates.zathura = {
    input_path = pkgs.matugenTemplates.zathura.noctalia;
    output_path = "${xdg.config.directory}/zathura/zathurarc";
  };
}
