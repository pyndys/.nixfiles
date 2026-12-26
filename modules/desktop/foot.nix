{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
  matugen_output = "${xdg.config.directory}/foot/matugen.ini";
in
{
  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  programs.foot = {
    enable = true;

    settings.main = {
      font = "JetBrainsMono Nerd Font:size=12.5";
      include = [ matugen_output ];
    };
  };

  hjem.users.pyndys.programs.matugen.settings.templates.foot = {
    input_path = pkgs.matugenTemplates.foot.dux;
    output_path = matugen_output;
  };
}
