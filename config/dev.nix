{ config, pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    sops
    git-agecrypt
    vscode
    nixd
    nix-diff
    deploy-rs
    kubectl
    kubectx
    kubectl-cnpg
    kubernetes-helm
    pv-migrate
    k9s
    argocd
    gcc
    go
    gopls
    pi-coding-agent
    nodejs_24
    python3
    bubblewrap
    socat
  ];
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
    };
  };
  programs.virt-manager.enable = true;
  users.users.nigel = {
    extraGroups = [ "libvirtd" ];
  };

  virtualisation.podman = {
    enable = true;
    dockerSocket.enable = true;
    autoPrune.enable = true;
    dockerCompat = true;
  };

  sops.secrets."users/nigel/admin-key" = {
    owner = "nigel";
  };

  home-manager.users.nigel.home = {
    sessionVariables.SOPS_AGE_KEY_FILE = config.sops.secrets."users/nigel/admin-key".path;
  };

  nix = {
    nixPath = [ "nixpkgs=flake:nixpkgs" "nixos-config=/home/nigel/nixos-config" ];
    registry.nixpkgs.flake = inputs.nixpkgs;
    channel.enable = false;
  };
}
