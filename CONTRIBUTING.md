# Contributing to HyChat

Thank you for your interest in contributing to HyChat!

HyChat is an early-stage open-source project. Contributions of code, bug reports, UI ideas, documentation, and constructive feedback are welcome.

## Before you start

For larger changes, open an issue first to discuss the idea and avoid duplicated work.

For small fixes and documentation improvements, feel free to open a merge request directly.

## Development environment

HyChat uses Rust, Qt Quick/QML, and Qt Bridge for Rust.

We recommend using the project's Nix/devenv environment.

### Clone

```bash
git clone https://gitlab.com/jamium/HyChat.git
cd HyChat
```

### Activate devenv

With direnv:

```bash
direnv allow
```

Or activate it manually:

```bash
devenv shell
```

The project lockfiles should be preserved so contributors use the same pinned dependencies.

## Development workflow

Create a branch for your change:

```bash
git switch -c feat/your-feature
```

Suggested branch prefixes:

- `feat/` for new features
- `fix/` for bug fixes
- `docs/` for documentation
- `refactor/` for code restructuring
- `chore/` for maintenance

Make your changes in focused commits.

## Quality checks

Run these checks before submitting a merge request:

```bash
# Rust formatting
cargo fmt --all

# Compilation
cargo check --locked

# Linting
cargo clippy --locked --all-targets -- -D warnings

# Tests
cargo test --locked --all-targets
```

For changes to the Qt/QML interface, also run the application locally and check the affected screens.

The GitLab pipeline runs the automated checks on pushes and merge requests. Graphical behavior still needs to be checked locally.

## Contribution guidelines

- Keep changes focused and easy to review.
- Follow existing Rust and QML conventions.
- Add tests when introducing testable functionality.
- Keep documentation updated when behavior changes.
- Explain significant architectural changes in your merge request.
- Do not commit build artifacts, generated caches, credentials, or personal configuration.
- Do not modify lockfiles unnecessarily.
- Include relevant UI screenshots when changing visible interface elements.

## Merge requests

Submit your merge request against the `main` branch.

Please include:

1. A clear description of the change.
2. The reason for the change.
3. Relevant issue links, if applicable.
4. Commands used to test the changes.
5. Screenshots for significant UI changes.

Keep merge requests focused. Smaller changes are easier to review and integrate.

## Code of conduct

Be respectful, constructive, and welcoming. Treat contributors of all experience levels with consideration.

## License

By submitting a contribution, you agree that your contribution may be distributed under the project's MIT License.
