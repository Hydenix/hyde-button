{ self, ... }:
let
  module =
    {
      config,
      lib,
      pkgs,
      options,
      ...
    }:
    let
      cfg = config.hydenix.extensions.hyde-button;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
      options.hydenix.extensions.hyde-button = {
        enable = lib.mkEnableOption "hyde-button keybinding overlay";
        autostart = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Start the hyde-button daemon with Hyprland.";
        };
      };

      config = lib.mkIf cfg.enable (
        lib.mkMerge [
          { home.packages = [ package ]; }

          # Only when hydenix is imported, which declares this option.
          (lib.optionalAttrs (options ? hydenix.hm.hyprland.extraConfig) {
            # Order 500 puts this above the user's own extraConfig.
            hydenix.hm.hyprland.extraConfig = lib.mkOrder 500 (
              ''
                hl.layer_rule({ match = { namespace = "hyde-button" }, blur = true })
              ''
              + lib.optionalString cfg.autostart ''
                hl.exec_cmd("hyde-button")
              ''
            );
          })
        ]
      );
    };
in
{
  flake = {
    modules.homeManager.hyde-button = module;
  };
}