{ lib, nixos-hardware, ... }:
{
  imports = [
    ./disk-config.nix
    ./hardware-configuration.nix
    ../common/secure-boot.nix
    nixos-hardware.nixosModules.framework-13-7040-amd
  ];

  services.fprintd.enable = false;
  hardware.sensor.iio.enable = false;

  boot.extraModprobeConfig = ''
    options ttm pages_limit=6291456
    options ttm page_pool_size=6291456
  '';

  services.k3s = {
    # Temporarily agent-mode only, until bacon decomission
    role = "agent";
    disable = lib.mkForce [];

    serverAddr = "https://elka:6443";
    nodeTaint = [
      "llm=true:NoSchedule"
    ];
  };
}
