# Project status

## Cloud builds

- See AGENTS.md for the permanent cloud-first policy, build commands and commit-specific download script. Local Windows is for editing and authorized physical-device tests.
- `windows.yml` and `android.yml` replace the previous standalone Python and Android jobs while retaining their essential checks. The Rust job activates when a pinned Cargo project is added under `desktop/native/`.
- Development artifacts are retained for seven days. The collector stores them under `Artifacts/Windows`, `Artifacts/Android` and `Artifacts/Logs` beneath the directory where it is called.
- Check the Actions runs for the exact pushed SHA before using a build. Release APKs are currently unsigned. On-device testing must be authorized.

## Hosted verification on December 25, 2026

- Commit [1dbb6b9](https://github.com/docfaizal/Agent-Dev-Template/commit/1dbb6b9c49fbcc476f2f4a74bf64bb0da2c62ead) passed [Windows and Ubuntu CLI tests](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51736020534), [cold Android development](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51736020417), [warm Android development](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51736341481) and [Android release](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51736455224). The local downloads include the wheel, debug-signed APK and unsigned R8 release APK. The release SHA-256 matched.
- On the same commit and Ubuntu image, the Android build job ran in 117 s cold and 30 s warm. Gradle wrapper validation and cache lookup/restore took 2 s and 6 s. Saving took 5 s on the cold run and the warm hit skipped saving. The Gradle build step fell from 102 s to 15 s, dependency resolution from 7.48 s to 0.34 s, and Kotlin compilation from 12.13 s to 0.08 s on a cache hit. APK upload took 1 s and 2 s. The template has no Android unit-test sources yet. The release job took 48 s.
- The [first wrapper bootstrap](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51735192836/attempts/1) failed with Maven Central HTTP 429 and succeeded on retry. Gradle 8.13 produces an end-of-support annotation and stays pinned to the verified build combination for now.
- After the shared Cargo profile fix, [Windows and Ubuntu CLI tests](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51737120072) also passed on commit `3e4d92e`. The updated wheel and test reports were downloaded. Android sources and its workflow were unchanged.

## Current

- The template provides a Kotlin Android smoke app and a Python CLI with an installed-package smoke test.
- GitHub Actions builds a debug APK and builds, installs and tests a Python wheel on Windows and Linux.
- The [Android APK run](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51612907390) and [Python CLI run](https://github.com/docfaizal/Agent-Dev-Template/actions/runs/51612907247) passed. Both artifacts were downloaded and inspected.

## Next

- In a repository generated from this template, set the project name, Android application ID and Python package and command names. Record the first deliverable here and run the workflows for the components you keep.
