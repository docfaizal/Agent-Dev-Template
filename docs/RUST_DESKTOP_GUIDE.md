# Rust Windows Desktop Framework Guide

Choose the smallest stack that fits the app. Keep all compilation on GitHub Actions (`windows.yml`).

| Framework | Binary & compile weight | Windows responsiveness | Best for |
| --- | --- | --- | --- |
| **`egui` / `eframe`** *(recommended default)* | Small binary, fast CI compile, minimal crate churn | Smooth 60+ fps immediate-mode UI, crisp on high-DPI, zero stutter | Utilities, system tools, diagnostics, file/ADB tools, dashboards |
| **`gpui`** (Zed's GPU UI) | Heavier compile, evolving Windows APIs, larger dep tree | Ultra-slick custom GPU rendering and typography | Flagship desktop apps where bespoke visual polish justifies heavier builds |
| **`Slint`** | Moderate compile, clean declarative `.slint` files | Native-feel, low RAM/CPU, crisp layouts | Settings apps, compact tools with clean designer-friendly UI |
| **`windows-rs` (native Win32)** | Tiny binary, fastest compile, zero runtime bloat | Instant startup, true native controls | Tray utilities, launchers, headless helpers, CLI + minimal dialog |

## Opting in a Rust Windows app

1. Create `desktop/native/` with `Cargo.toml`, committed `Cargo.lock`, and pinned `rust-toolchain.toml` (e.g. `channel = "1.93.0"`, `targets = ["x86_64-pc-windows-msvc"]`).
2. `windows.yml` auto-detects `desktop/native/Cargo.toml` and reads the binary name from `[[bin]] name` or `[package] name` (or `.github/project.json` `windows.binaryName`).
3. Use `windows_subsystem = "windows"` in `main.rs` for GUI apps so no console window flashes.
4. Keep `Cargo.toml` strict: avoid unnecessary proc-macro/telemetry crates, keep `lto = true`, `codegen-units = 1`, and `strip = "symbols"` under `[profile.release]`.
