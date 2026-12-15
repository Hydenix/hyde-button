# hydenix-hyde-button

An optional [hydenix](https://github.com/ClementBobin/hydenix) extension for
[HyDE-Project/hyde-button](https://github.com/HyDE-Project/hyde-button): hyde-button keybinding overlay.

The upstream source is not copied here. It is downloaded at the revision pinned in
`.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

Builds `hyde-button` with the latest stable Rust from rust-overlay (the crate needs Rust 1.98+).

## Use

Nothing is enabled by default. Add the module to your Home Manager config and switch it on:

```nix
# flake.nix (tack: add `hydenix-hyde-button` to your .tack/pins.toml)
inputs.hydenix-hyde-button.url = "github:ClementBobin/hydenix-hyde-button";

# home-manager
imports = [ inputs.hydenix-hyde-button.homeModules.default ];
hydenix.extensions.hyde-button.enable = true;
```

The package is also available as `packages.<system>.default` and `overlays.default`.

## Develop

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```
