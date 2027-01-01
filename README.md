# Rust template

A starting point for Rust projects in [Nova](https://nova.app) on macOS.

## What you get

- Nova tasks: **Debug** (build, run with LLDB breakpoints, clean) and **Test**
- Stable toolchain with Clippy, rustfmt, rust-analyzer and the standard library source
- An example unit test
- A GitHub Actions workflow that checks formatting, runs Clippy and tests

## Requirements

- [Nova](https://nova.app)
- [rustup](https://rustup.rs)
- Xcode Command Line Tools (`xcode-select --install`)

## Getting started

1. Copy this folder, without `target/` and `.git/`.
2. Set up and name your project:

   ```sh
   sh scripts/setup.sh
   sh scripts/rename.sh my-project
   ```

3. Open the folder in Nova and install a Rust extension from the Extension Library,
   for completion and inline errors.
4. Select the **Debug** task, set a breakpoint and press Run.

The binary is always `target/debug/app`, so renaming the package keeps debugging working.
To ship it under another name, change `[[bin]] name` in `Cargo.toml` and the
executable path in the Debug task.
