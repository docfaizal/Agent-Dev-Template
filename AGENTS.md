# Agent instructions

- Read `STATUS.md` and check recent commits and GitHub Actions before starting work.
- Prefer simple native APIs, proven tools, minimal dependencies, and zero runtime bloat. Keep memory and concurrency bounded.
- Keep commits small and focused. Update `STATUS.md` after meaningful milestones.
- Keep instructions and build steps portable across Codex, Antigravity, OpenCode, and web chat planners (Gemini Web / Claude Web via Repomix).
- Never commit private data, signing keys, credentials, or sensitive device logs. Ask for explicit confirmation before destructive device actions.
- GitHub is the source of truth. Push completed work and verify CI runs on the exact pushed commit SHA before handing off.

## Cloud-first build policy (zero local bloat)

- This Windows computer is strictly an editor, Git/GitHub CLI terminal, and physical-device test bench. Run **all** compilation, dependency resolution, formatting checks, linting, tests, and Repomix bundling on GitHub-hosted Actions runners. Never register this PC as a self-hosted runner.
- Do **not** install Rustup, Rust/Cargo, Visual Studio, MSVC Build Tools, extra Windows SDKs, JDKs, Kotlin, Gradle, Android SDK/NDK, Android Studio, emulators, Docker, WSL, or Node.js/npm locally.
- Never silently install or uninstall software via Winget, Scoop, Chocolatey, or other package managers.
- Keep the local setup to Git, GitHub CLI (`gh`), ADB Platform Tools, coding agents, source code, and downloaded EXEs/APKs. Ask before installing an APK or launching a downloaded EXE on the device.

## Dynamic project configuration

- Optional `.github/project.json` overrides auto-detected names (`name`, `android.artifactPrefix`, `android.platform`, `android.buildToolsVersion`, `windows.binaryName`, `windows.artifactPrefix`, `repomix.style`). If left empty, `.github/scripts/plan-build.ps1` infers everything from `android/settings.gradle.kts`, `desktop/native/Cargo.toml`, and the GitHub repository name.
- Both `android.yml` and `windows.yml` auto-skip any component whose manifest is missing.

## Workflows and anti-429 policy

- **`android.yml` (Ubuntu):**
  - `android/settings.gradle.kts` uses Google's read-only GCS Maven Central mirror (`https://maven-central.storage-download.googleapis.com/maven2/`) **first** and filters `google()` and `gradlePluginPortal()` by group/module content. This prevents shared CI runner HTTP 429 errors and prevents `plugins.gradle.org` redirects back to `repo.maven.apache.org`.
  - Keep `gradle.lockfile` strict (`LockMode.STRICT`). When adding GitHub-hosted libs (e.g. `topjohnwu/libsu`), enable JitPack with `content { includeGroup("com.github.topjohnwu.libsu") }`.
  - Same-repo branches and the default branch may write Gradle caches; PRs from forks stay read-only.
  - Release signing uses the `android-release-signing` GitHub Environment with standard names: `ANDROID_RELEASE_KEYSTORE` (base64 PKCS12), `ANDROID_RELEASE_PASSWORD`, and variable `ANDROID_RELEASE_CERT_SHA256`. Dispatch `profile=release` with `sign_release=true` (and optional `source_release_run` to sign an existing unsigned build without recompiling).
- **`windows.yml` (Windows x64):**
  - Activates when `desktop/native/Cargo.toml` exists. Uses `Swatinem/rust-cache` (writable on default and same-repo branches), `cargo fetch --locked`, `cargo fmt --all -- --check`, `cargo clippy --locked --offline -D warnings`, `cargo test --locked --offline`, and `cargo build --locked --offline` for `x86_64-pc-windows-msvc`.
  - See [docs/RUST_DESKTOP_GUIDE.md](docs/RUST_DESKTOP_GUIDE.md) for choosing between `egui`, `gpui`, `Slint`, and `windows-rs`.
- **`repomix.yml` (Ubuntu):**
  - Generates downloadable Markdown/XML context packs (`full`, `android`, `desktop`) on `main` pushes and manual dispatch with zero local Node/npm installation. Attach these packs in Gemini Web / Claude Web for architecture planning.

## Locating runs and downloading artifacts

- Push changes, then find the exact run with `gh run list --workflow <file> --commit <full-sha>`. Watch with `gh run watch <id> --exit-status`.
- Download outputs cleanly into `Artifacts/Windows`, `Artifacts/Android`, `Artifacts/Repomix`, and `Artifacts/Logs`:

```powershell
& .\.github\scripts\Get-BuildArtifacts.ps1 `
  -Repository <owner/repo> `
  -Commit <full-sha> `
  -Workflow android.yml   # or windows.yml | repomix.yml
```
