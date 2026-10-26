{ pkgs, ... }:

let
  qt = pkgs.qt6;

  qtEnv = qt.env "qt-hychat-${qt.qtbase.version}" [
    qt.qtdeclarative
    qt.qtquick3d
    qt.qttools
    qt.qtsvg
  ];
in
{
  languages.rust = {
    enable = true;
    channel = "nixpkgs";
  };

  packages = [
    # Qt 6
    qtEnv

    # Graphics
    pkgs.libglvnd

    # Build tools
    pkgs.cmake
    pkgs.ninja
    pkgs.pkg-config
    pkgs.gdb
    pkgs.clang
    pkgs.llvmPackages.libclang
  ];

  env = {
    QT_VERSION_MAJOR = "6";
  };

  enterShell = ''
    export TMPDIR="$PWD/.tmp"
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
