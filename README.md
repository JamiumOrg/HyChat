<div align="center">
  <img src="src/desktop_assets/hychat-1.png" width="160" alt="HyChat logo">

  # HyChat

  **Connect. Collaborate. Create.**
</div>

**A free, open-source, Skype-inspired chat application by Jamium.**

HyChat aims to provide a modern, privacy-focused desktop chat experience, without advertisements or telemetry. HyChat stands for 'Hybrid Chat' as it will get features including Video Conference Mode Feature called 'HyChat Meet' and more like IDE Collab, Git Collab, and Design Figma-style collab, fully Free and Open-Source.

## Project status

HyChat is in early development. The current codebase is an application UI prototype. Messaging backends, protocol integration, and production-ready authentication are not implemented yet.

It is not ready for production use.

## Technology

| Technology | Purpose |
|---|---|
| Rust | Application backend |
| Qt Quick / QML | User interface |
| Qt Bridge for Rust | Rust and Qt integration |
| Nix Flakes | Reproducible development inputs |
| devenv | Development environment |
| direnv | Automatic environment activation |

## Getting started

### Prerequisites

The recommended development setup uses:

- Nix with Flakes enabled
- devenv
- direnv (optional, recommended)
- Git

Qt Bridge for Rust currently requires Rust 1.88 or newer, Qt 6.12 or newer, a C++ toolchain, and `qmake`.

### Clone the repository

```bash
git clone https://gitlab.com/jamium/HyChat.git
cd HyChat
```

### Activate the development environment

With direnv:

```bash
direnv allow
```

The environment will automatically activate when entering the project directory.

Alternatively:

```bash
devenv shell
```

### Build and run

```bash
cargo check --locked
cargo run --locked
```

## Project structure

```text
HyChat/
├── src/
│   ├── Main.qml
│   ├── main.rs
│   ├── lucide_assets.rs
│   └── lucide_assets/
├── Cargo.toml
├── Cargo.lock
├── devenv.nix
├── devenv.yaml
├── devenv.lock
├── flake.nix
├── flake.lock
├── shell.nix
└── LICENSE
```

## Development checks

Before submitting changes, run:

```bash
cargo fmt --all
cargo check --locked
cargo clippy --locked --all-targets -- -D warnings
cargo test --locked --all-targets
```

## Contributing

Contributions, suggestions, bug reports, and feedback are welcome!

Read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting a merge request.

- [Issue tracker](https://gitlab.com/jamium/HyChat/-/issues)
- [Merge requests](https://gitlab.com/jamium/HyChat/-/merge_requests)
- [GitLab repository](https://gitlab.com/jamium/HyChat)

## License

HyChat is licensed under the MIT License. See [LICENSE](LICENSE).
