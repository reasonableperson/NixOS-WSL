# Building your own system tarball

You need a system with [Nix installed](https://nixos.org/guides/install-nix.html).
From a checkout of NixOS-WSL, build the x86_64 image without `sudo`:

```sh
nixos-rebuild build-image --flake .#default --image-variant wsl -L
```

The result is `result/nixos.wsl`. For ARM64, use `--flake .#aarch64`;
the result is `result/nixos.aarch64.wsl`. Use `-L` to display build logs.
See [Installing](install.md) for how to import the result into WSL.

If you have Nix but not `nixos-rebuild`, build the same image directly:

```sh
nix build .#nixosConfigurations.default.config.system.build.images.wsl
```

Without flakes, run this from the checkout:

```sh
nix-build -A nixosConfigurations.default.config.system.build.images.wsl
```

## Using your own configuration

Point `--flake` at your configuration and use its name instead of `default`.
The configuration must import the NixOS-WSL module, which registers the `wsl`
image variant. Selecting the variant enables WSL in the image without changing
the original configuration. The default user must have a fixed UID and primary
group GID, as in the provided configurations.

Set `wsl.tarball.configPath` to bundle your configuration directory in
`/etc/nixos`. To use a different output filename, set:

```nix
image.modules.wsl.image.fileName = "my-nixos.wsl";
```

The result is then `result/my-nixos.wsl`.

## Provisioning files after import

The old root-run builder and its `--extra-files` and `--chown` flags have been
removed. Manage public configuration through NixOS options where possible.
For private files or per-installation state, import the image and open a root
shell from Windows with `wsl --distribution <name> --user root`. Copy files
into place there and set their ownership and permissions as needed. If you
are restoring an SSH host key, do so before enabling SSH access.

Do not include private files in the Nix build: its inputs and resulting
archive are stored in the Nix store and can be readable by other users.
