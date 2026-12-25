# Agent Dev Template

Use **Use this template** on GitHub for an Android app, a desktop utility, or both. Name your project and record its first task in STATUS.md.

- `android/` contains a minimal Kotlin app. The **Android** workflow builds and lints it on Ubuntu with Gradle 8.13, Temurin 17, AGP 8.13.2 and Android SDK 36.
- `desktop/` contains a Python CLI with an installed-package smoke test. The **Windows** workflow tests its wheel on Windows and Ubuntu. Enable a Rust desktop by adding a Cargo project and committed lockfile under `desktop/native/`, including a pinned `rust-toolchain.toml`. Set `WINDOWS_BINARY` to the built executable name in `.github/workflows/windows.yml`.
- Remove a sample component if you do not need it. The workflows detect which build manifests are present and skip absent components.
- Run builds in GitHub Actions. Select `profile=release` for optimized output. Follow AGENTS.md for artifact download commands and the local development policy.

## Continue with any coding agent

> Read AGENTS.md and STATUS.md. Inspect recent commits and GitHub Actions results. Continue the next unfinished task in STATUS.md. Implement and test a focused change, push it, verify the exact commit's cloud runs, and record results and blockers.
