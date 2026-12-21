{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
in
{
  environment.systemPackages = [ pkgs.prismlauncher ];

  hjem.users.pyndys.programs.matugen.settings.templates.prismlauncher = {
    input_path = pkgs.matugenTemplates.prismlauncher;
    output_path = "${xdg.data.directory}/PrismLauncher/themes/matugen/theme.json";
  };
}
