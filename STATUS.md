# Project status

## Template optimization (December 26, 2026)

- Removed the unused Python CLI sample so the template stays focused on **Kotlin Android** and opt-in **Rust Windows x64** apps.
- Added dynamic component/name detection via `.github/project.json` (optional) and `.github/scripts/plan-build.ps1` (auto-reads `rootProject.name`, `Cargo.toml`, and repo name).
- Fixed **Maven Central HTTP 429** CI failures:
  - Configured Google's read-only GCS Maven Central mirror (`https://maven-central.storage-download.googleapis.com/maven2/`) as primary in both `pluginManagement` and `dependencyResolutionManagement`.
  - Scoped `google()` and `gradlePluginPortal()` with `content` filters so ordinary JARs (`kotlin-stdlib`, etc.) never bounce back to `repo.maven.apache.org`.
  - Fixed cache-write policy so default and same-repo branches write Gradle and Cargo caches (only fork PRs stay read-only).
  - Added bounded HTTP retry/backoff settings in `android/gradle.properties` and a 1-retry guard in `android.yml`.
- Added `.github/workflows/repomix.yml` and `repomix.config.json` to generate full and per-component Repomix bundles in the cloud (zero local Node/npm needed).
- Added reusable `sign-release` job in `android.yml` using `android-release-signing` environment (`ANDROID_RELEASE_KEYSTORE`, `ANDROID_RELEASE_PASSWORD`, `ANDROID_RELEASE_CERT_SHA256`).
- Updated `Get-BuildArtifacts.ps1` to support `repomix.yml` and signed release APKs.
- Added [docs/RUST_DESKTOP_GUIDE.md](docs/RUST_DESKTOP_GUIDE.md) comparing `egui`, `gpui`, `Slint`, and `windows-rs`.

## Verification

- Pending push and live GitHub Actions verification (Android cold/warm cache hit, Maven Central 429 check, Repomix bundle generation).

## Next

- In repositories generated from this template, set app/package names, optionally configure `android-release-signing`, and record the first deliverable here.
