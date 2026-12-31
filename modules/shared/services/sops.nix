{ ... }:

{
  # sops-nix ready for encrypted secrets (e.g. RCON password)
  # Generate an age key on mc-server and configure .sops.yaml before enabling secrets.
  sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
}
