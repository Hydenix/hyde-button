{ self, ... }:
let
  module =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.hydenix.extensions.hyde-button;
      allowUnfree = pkgs.config.allowUnfree or false;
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
      };

      config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ];
      };
    };
in
{
  flake = {
    modules.homeManager.hyde-button = module;
    homeModules.default = module;
  };
}
