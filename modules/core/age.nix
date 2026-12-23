{ inputs, ... }:
{
  imports = [ inputs.ragenix.nixosModules.default ];
  age = {
    identityPaths = [ "/etc/agenix/id_ed25519" ];
    secrets = {
      "github-ssh" = {
        file = ../../secrets/github-ssh.age;
        owner = "pyndys";
        group = "users";
        mode = "0600";
      };
      "hashed-password" = {
        file = ../../secrets/hashed-password.age;
        owner = "root";
        group = "root";
        mode = "0400";
      };
      "luks-password" = {
        file = ../../secrets/luks-password.age;
        owner = "root";
        group = "root";
        mode = "0400";
      };
      "mihomo-config" = {
        file = ../../secrets/mihomo-config.age;
        owner = "root";
        group = "root";
        mode = "0400";
      };
    };
  };
}
