{ pkgs, ... }:

let
  qtEnv = with pkgs.qt6; env "qt-hychat-${qtbase.version}" [
    qtdeclarative
    qtquick3d
    qttools
    qtsvg
  ];
in
{
  languages.rust.enable = true;

  packages = [
    pkgs.rustup
    qtEnv
    pkgs.libglvnd
    pkgs.cmake
    pkgs.ninja
    pkgs.pkg-config
    pkgs.gdb
    pkgs.clang
    pkgs.llvmPackages.libclang
  ];

  env = {
    LIBCLANG_PATH = "${pkgs.llvmPackages.libclang.lib}/lib";
    QT_VERSION_MAJOR = "6";
  };

  enterShell = ''
    export TMPDIR="$DEVENV_ROOT/.tmp"
    export TMP="$TMPDIR"
    export TEMP="$TMPDIR"
    export TEMPDIR="$TMPDIR"
    mkdir -p "$TMPDIR"

    echo "🦀 HyChat development shell"
    echo "Qt:    $(qmake --version | tail -n 1)"
    echo "Rust:  $(rustc --version)"
    echo "Cargo: $(cargo --version)"
  '';
}
