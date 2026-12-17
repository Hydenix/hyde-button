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
    in
    {
      options.hydenix.extensions.hyde-button = {
        enable = lib.mkEnableOption "hyde-button keybinding overlay";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
          defaultText = lib.literalExpression "hydenix-hyde-button.packages.\${system}.default";
          description = "The package to install from.";
        };
        autostart = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Start the hyde-button daemon with Hyprland.";
        };
      };

      config = lib.mkIf cfg.enable (
        lib.mkMerge [
          { home.packages = [ cfg.package ]; }

          # Only when hydenix is imported, which declares this option.
          (lib.optionalAttrs (options ? hydenix.hm.hyprland.extraConfig) {
            # Order 500 puts this above the user's own extraConfig.
            hydenix.hm.hyprland.extraConfig = lib.mkOrder 500 (
              ''
                hl.layer_rule({ match = { namespace = "hyde-button" }, blur = true })
              ''
              + lib.optionalString cfg.autostart ''
                hl.on("hyprland.start", function()
                  hl.exec_cmd("${lib.getExe cfg.package}")
                end)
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
