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
      cursor = {
        shape = "beam";
        blinking = true;
      };
      effects.trail-cursor = true;
      fonts = {
        size = 16;
        family = "JetBrainsMono Nerd Font";
      };
      navigation.mode = "Plain";
    };
  };
}
