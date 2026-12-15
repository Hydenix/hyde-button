{ inputs, ... }:
let
  build = pkgs: pkgs.callPackage ./_package.nix { inherit (inputs) src; };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        hyde-button = build pkgs;
        default = self'.packages.hyde-button;
      };
      checks.hyde-button = self'.packages.hyde-button;
    };

  # For consumers that want it built with their own nixpkgs.
  flake.overlays.default = final: _prev: { hyde-button = build (final.extend (import inputs.rust-overlay)); };
}
