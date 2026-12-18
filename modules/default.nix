{ lib, ... }: {
  imports = [
    ./docker-desktop.nix
    ./interop.nix
    ./recovery.nix
    ./ssh-agent.nix
    ./systemd
    ./usbip.nix
    ./version.nix
    ./welcome.nix
    ./wsl-conf.nix
    ./wsl-distro.nix

    (lib.mkRemovedOptionModule [ "wsl" "docker-native" ]
      "Additional workarounds are no longer required for Docker to work. Please use the standard `virtualisation.docker` NixOS options.")
    (lib.mkRemovedOptionModule [ "wsl" "interop" "preserveArgvZero" ]
      "wsl.interop.preserveArgvZero is now always enabled, as used by modern WSL versions.")
    (lib.mkRemovedOptionModule [ "wsl" "tarball" "includeConfig" ]
      "The tarball is now always generated including configuration.")
  ];

  options.wsl.tarball.configPath = lib.mkOption {
    type = lib.types.nullOr lib.types.path;
    default = null;
    description = "Path to system configuration which is copied into the tarball";
  };

  config.image.modules.wsl = ./image.nix;
}
