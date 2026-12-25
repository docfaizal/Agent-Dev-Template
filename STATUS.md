# Project status

## Cloud builds

- See AGENTS.md for the permanent cloud-first policy, build commands and commit-specific download script. Local Windows is for editing and authorized physical-device tests.
- `windows.yml` and `android.yml` replace the previous standalone Python and Android jobs while retaining their essential checks. The Rust job activates when a pinned Cargo project is added under `desktop/native/`.
- Development artifacts are retained for seven days. The collector stores them under `Artifacts/Windows`, `Artifacts/Android` and `Artifacts/Logs` beneath the directory where it is called.
- Check the Actions runs for the exact pushed SHA before using a build. Release APKs are currently unsigned. On-device testing must be authorized.
## Current

- The template provides a Kotlin Android smoke app and a Python CLI with an installed-package smoke test.
- GitHub Actions builds a debug APK and builds, installs and tests a Python wheel on Windows and Linux.
- The [Android APK run](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51612907390) and [Python CLI run](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51612907247) passed. Both artifacts were downloaded and inspected.

## Next

- In a repository generated from this template, set the project name, Android application ID and Python package and command names. Record the first deliverable here and run both workflows.
