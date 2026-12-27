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

  services.k3s = {
    serverAddr = "https://elka:6443";
    nodeTaint = [
      "llm=true:NoSchedule"
    ];
    extraKubeletConfig = {
      systemReserved.memory = "18Gi";
    };
  };
}
