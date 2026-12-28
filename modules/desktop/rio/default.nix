{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
in
{
  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  hjem.users.pyndys = {
    packages = [ pkgs.rio ];

    programs.matugen.settings.templates.rio = {
      input_path = ./dux-matugen-template.toml;
      output_path = "${xdg.config.directory}/rio/themes/matugen.toml";
    };

    xdg.config.files."rio/config.toml".source = (pkgs.formats.toml { }).generate "rio_config.toml" {
      theme = "matugen";
      confirm-before-quit = false;
      effects.trail-cursor = true;
      navigation.mode = "Plain";
      fonts = {
        size = 16;
        family = "JetBrainsMono Nerd Font";
      };
    };
  };
}
