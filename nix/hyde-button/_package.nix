{
  lib,
  makeRustPlatform,
  rust-bin,
  makeWrapper,
  pkg-config,
  libxkbcommon,
  wayland,
  vulkan-loader,
  libGL,
  fontconfig,
  src,
}:
let
  rust = rust-bin.stable.latest.default;
  rp = makeRustPlatform {
    cargo = rust;
    rustc = rust;
  };
  runtimeLibs = [ libxkbcommon vulkan-loader libGL wayland ];
in
rp.buildRustPackage {
  pname = "hyde-button";
  version = (lib.importTOML "${src}/Cargo.toml").workspace.package.version;

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "iced_layershell-0.2.1" = "sha256-81PcwFdCXwVKRhGJ8hKyHpAKirJXIVlENBs+a6BZFGw=";
    };
  };

  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];
  buildInputs = [ libxkbcommon wayland ];

  doCheck = false;

  postFixup = ''
    wrapProgram $out/bin/hyde-button \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs} \
      --prefix PATH : ${lib.makeBinPath [ fontconfig ]}
  '';

  meta = {
    description = "Keybinding overlay for HyDE on Hyprland, shown while the modifier is held";
    homepage = "https://github.com/HyDE-Project/hyde-button";
    license = lib.licenses.mit;
    mainProgram = "hyde-button";
    platforms = lib.platforms.linux;
  };
}
