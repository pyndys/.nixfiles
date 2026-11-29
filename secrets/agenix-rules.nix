let
  ## Shared age identity installed at /etc/agenix/id_ed25519 on both hosts.
  me = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFpYSW9YPisJT71uv4qjckjRc6FEPo9JTbFdddPEFe8k";
in
{
  "github-ssh.age".publicKeys = [ me ];
  "hashed-password.age".publicKeys = [ me ];
  "luks-password.age".publicKeys = [ me ];
  "mihomo-config.age".publicKeys = [ me ];
}
