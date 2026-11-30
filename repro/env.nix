# Everything Endstone and the Bedrock server need at runtime.
let
  pkgs = import (fetchTarball "https://channels.nixos.org/nixos-25.11/nixexprs.tar.xz") { };
  libs = with pkgs; [
    stdenv.cc.cc.lib
    llvmPackages.libcxx
    zlib
    openssl
    curl
  ];
in
pkgs.buildEnv {
  name = "endstone-repro-env";
  paths = [
    pkgs.python312
    (pkgs.writeTextDir "etc/endstone-env.sh" ''
      export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath libs}
      export ENDSTONE_LOADER=${pkgs.stdenv.cc.bintools.dynamicLinker}
    '')
  ];
}
