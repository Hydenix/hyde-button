{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.hyde-button;
      hyde-button = self.modules.homeManager.hyde-button;
    };

    # Use it as `package = pkgs.hyde-button` once the overlay is applied.
    overlays.default = final: _prev: {
      hyde-button = final.callPackage ./hyde-button/_package.nix { src = inputs.src-hyde-button; };
    };
  };
}