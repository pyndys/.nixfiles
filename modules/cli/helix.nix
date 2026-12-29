{ config, pkgs, ... }:
let
  xdg = config.hjem.users.pyndys.xdg;
in
{
  environment.sessionVariables.EDITOR = "hx";

  hjem.users.pyndys = {
    packages = [ pkgs.helix ];

    programs.matugen.settings.templates.helix = {
      input_path = pkgs.matugenTemplates.helix.noctalia;
      output_path = "${xdg.config.directory}/helix/themes/matugen.toml";
    };

    xdg.config.files = {
      "helix/config.toml".source = (pkgs.formats.toml { }).generate "hx_config.toml" {
        theme = "matugen";
        editor = {
          color-modes = true;
          lsp.display-messages = false;
          cursor-shape = {
            normal = "bar";
            insert = "bar";
          };
        };
      };

      "helix/languages.toml".source = (pkgs.formats.toml { }).generate "hx_languages.toml" {
        language = [
          {
            name = "nix";
            auto-format = true;
          }
          {
            name = "python";
            auto-format = true;
          }
        ];
      };
    };
  };
}
