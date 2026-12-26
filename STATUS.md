# Project status

## Template optimization (December 26, 2026)

- Removed the unused Python CLI sample so the template stays focused on **Kotlin Android** and opt-in **Rust Windows x64** apps.
- Added dynamic component/name detection via `.github/project.json` (optional) and `.github/scripts/plan-build.ps1` (auto-reads `rootProject.name`, `Cargo.toml`, and repo name).
- Fixed **Maven Central HTTP 429** CI failures:
  - Configured Google's read-only GCS Maven Central mirror (`https://maven-central.storage-download.googleapis.com/maven2/`) as primary in both `pluginManagement` and `dependencyResolutionManagement`.
  - Scoped `google()` and `gradlePluginPortal()` with `content` filters so ordinary JARs (`kotlin-stdlib`, etc.) never bounce back to `repo.maven.apache.org`.
  - Fixed cache-write policy so default and same-repo branches write Gradle and Cargo caches (only fork PRs stay read-only).
  - Added bounded HTTP retry/backoff settings in `android/gradle.properties`, `chmod +x ./gradlew` safeguard, and a smart transient-error retry guard (`429/502/503/504`/timeouts only) in `android.yml`.
- Added `.github/workflows/repomix.yml` and `repomix.config.json` to generate full and per-component Repomix bundles in the cloud (zero local Node/npm needed).
- Added reusable `sign-release` job in `android.yml` using `android-release-signing` environment (`ANDROID_RELEASE_KEYSTORE`, `ANDROID_RELEASE_PASSWORD`, `ANDROID_RELEASE_CERT_SHA256`).
- Updated `Get-BuildArtifacts.ps1` to support `repomix.yml` and signed release APKs.
- Added [docs/RUST_DESKTOP_GUIDE.md](docs/RUST_DESKTOP_GUIDE.md) comparing `egui`, `gpui`, `Slint`, and `windows-rs`.

## Hosted verification

- Commit `0b796a7` passed all 3 workflows with zero Maven Central 429 errors:
  - `Android` cold build (`51929682514`): **75 s** (down from 117 s before — 36% faster cold).
  - `Android` warm build (`51929998738`): **48 s** (cache hit verified).
  - `Windows` (`51929682434`): passed (cleanly auto-skipped absent Rust crate).
  - `Repomix` (`51929682419`): passed (`Repomix-Agent-Dev-Template-*.zip`, 41,741 B).
- Commit `c28d49d` added the `chmod +x ./gradlew` safeguard and smart transient-only retry guard.

## Next

- In repositories generated from this template, set app/package names, optionally configure `android-release-signing`, and record the first deliverable here.
