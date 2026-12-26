# Agent Dev Template

Lean, cloud-first starter template for **Kotlin Android** apps (root/KernelSU-ready) and **Rust Windows x64** apps — with zero local compiler bloat, Maven Central 429 protection, reusable APK release signing, and automated **Repomix** bundles for web chat planning.

## What's included

- **`android/`** — Minimal Kotlin app with Gradle 8.13, Temurin 17, AGP 8.13.2, Android SDK 36, strict `gradle.lockfile`, **Google GCS Maven Central mirror**, and filtered `google()` / `gradlePluginPortal()` repositories (prevents shared CI HTTP 429 errors).
- **`desktop/native/` (opt-in)** — Add a pinned Cargo project (`Cargo.toml`, `Cargo.lock`, `rust-toolchain.toml`) to automatically enable `windows.yml`. See [docs/RUST_DESKTOP_GUIDE.md](docs/RUST_DESKTOP_GUIDE.md).
- **`.github/project.json`** — Optional single-file override; leave blank to auto-detect names from `settings.gradle.kts`, `Cargo.toml`, and your GitHub repo name.
- **`.github/workflows/repomix.yml`** — Generates downloadable full and per-component Repomix packs (`markdown`/`xml`/`plain`) in the cloud for Gemini Web / Claude Web planning.
- **`.github/workflows/android.yml`** — Debug, unit test, lint, R8 unsigned release, and protected `android-release-signing` job (supports signing an existing unsigned run ID without rebuilding).
- **`.github/workflows/windows.yml`** — Dynamic Rust Windows x64 CI (`fmt`, `clippy`, `test`, `build`, portable staging, SHA-256 checksums on release).
- **`.github/scripts/Get-BuildArtifacts.ps1`** — Verified downloader for APKs, Windows EXEs, Repomix packs, and timing/test reports.

## Starting a new project from this template

1. Click **Use this template** on GitHub.
2. Remove `android/` if building a Windows-only tool (workflows auto-skip missing stacks).
3. Update `android/settings.gradle.kts` (`rootProject.name`), `namespace`/`applicationId` in `android/build.gradle.kts`, or add `desktop/native/`.
4. (Optional for signed Android releases) Create GitHub Environment `android-release-signing` with secrets `ANDROID_RELEASE_KEYSTORE` (base64 `.p12`), `ANDROID_RELEASE_PASSWORD`, and variable `ANDROID_RELEASE_CERT_SHA256`.
5. Run builds and Repomix packs in GitHub Actions; download with `Get-BuildArtifacts.ps1`.

## Prompt for any coding agent

> Read `AGENTS.md` and `STATUS.md`. Check recent commits and GitHub Actions runs. Never install build tools locally — use GitHub Actions for all builds, tests, and Repomix bundles. Implement focused changes, push, verify CI for the exact pushed SHA, and update `STATUS.md`.
