{ config, pkgs, ... }: {
  services.mihomo = {
    enable = true;
    configFile = config.age.secrets."mihomo-config".path;
    tunMode = true;
    webui = pkgs.metacubexd;
  };
}
