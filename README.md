<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=hyde-button&amp;subtitle=keybinding+overlay+for+HyDE&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/hyde-button"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/hyde-button/stars.svg" /></a>
  <a href="https://github.com/Hydenix/hyde-button/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/hyde-button/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/hyde-button/actions/workflows/check.yml"><img alt="CI status" src="https://github.com/Hydenix/hyde-button/actions/workflows/check.yml/badge.svg" /></a>
</p>

## Overview

An optional [hydenix](https://github.com/Hydenix/shell) extension for [HyDE-Project/hyde-button](https://github.com/HyDE-Project/hyde-button). It installs `hyde-button`, a keybinding overlay for HyDE on Hyprland, shown while the modifier is held.

- ⌨️ Keybindings on screen while you hold the modifier
- 🦀 Built with the latest stable Rust from rust-overlay
- 🔌 Off until you enable it

## Usage

Nothing is enabled by default.

### With flakes (`flake.lock`)

No tack needed. Add the input to your `flake.nix`:

```nix
inputs = {
  hydenix.url = "github:Hydenix/shell";
  hyde-button.url = "github:Hydenix/hyde-button";
};
```

```sh
nix flake lock            # records the version in flake.lock
nix flake update hyde-button   # later: move to the newest commit
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.hyde-button]
url = "github:Hydenix/hyde-button"
```

```sh
tack update hyde-button
```

### Enable it

In your Home Manager config:

```nix
{ inputs, ... }:
{
  imports = [ inputs.hyde-button.homeModules.default ];
  hydenix.extensions.hyde-button.enable = true;
}
```

Your module needs `inputs` passed in through `home-manager.extraSpecialArgs = { inherit inputs; };`, which the hydenix template already does.

## Options

All options live under `hydenix.extensions.hyde-button`.

| Option | Default | Description |
| --- | --- | --- |
| `enable` | `false` | Turn the extension on |
| `package` | this flake's package | Package to install from |

The package is also available as `packages.<system>.default` and `overlays.default`.

## Development

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```

## License

The upstream source is not copied here. It is downloaded at the revision pinned in `.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

<p align="center">
  <a href="https://github.com/Hydenix/hyde-button/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/hyde-button.svg?mode=dark" /></a>
</p>
