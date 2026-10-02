{
  description = "HyChat development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      qtEnv = with pkgs.qt6; env "qt-hychat-${qtbase.version}" [
        qtdeclarative
        qtquick3d
        qttools
        qtsvg
      ];
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          # Rust
          pkgs.rustc
          pkgs.cargo
          pkgs.rustup
          pkgs.clippy
          pkgs.rustfmt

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

        LIBCLANG_PATH = "${pkgs.llvmPackages.libclang.lib}/lib";
        QT_VERSION_MAJOR = "6";

        CXXFLAGS =
          "-I${pkgs.qt6.qtdeclarative}/include/QtQml "
          + "-I${pkgs.qt6.qtdeclarative}/include/QtQml/${pkgs.qt6.qtdeclarative.version} "
          + "-I${pkgs.qt6.qtdeclarative}/include/QtQml/${pkgs.qt6.qtdeclarative.version}/QtQml";

        NIX_LDFLAGS = "-L${pkgs.libglvnd}/lib";
        LIBRARY_PATH = "${pkgs.libglvnd}/lib";

        shellHook = ''
          export TMPDIR="$HOME/hychat/.tmp"
          export TMP="$TMPDIR"
          export TEMP="$TMPDIR"
          export TEMPDIR="$TMPDIR"
          mkdir -p "$TMPDIR"

          export QMAKE="$(which qmake)"

          export QML2_IMPORT_PATH="${pkgs.qt6.qtdeclarative}/lib/qt-6/qml:${qtEnv}/lib/qt-6/qml"
          export QML_IMPORT_PATH="$QML2_IMPORT_PATH"

          export QT_PLUGIN_PATH="$(qmake -query QT_INSTALL_PLUGINS)"

          echo "🦀 HyChat development shell"
          echo "Qt:    $(qmake --version | tail -n 1)"
          echo "Rust:  $(rustc --version)"
          echo "Cargo: $(cargo --version)"
        '';
      };
    };
}
