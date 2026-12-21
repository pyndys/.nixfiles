{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
in
{
  environment.systemPackages = [ pkgs.metrolist ];

  hjem.users.pyndys.programs.matugen.settings.templates.metrolist = {
    input_path = ./metrolist-template.properties;
    output_path = "${xdg.config.directory}/metrolist/matugen.properties";
  };
}
