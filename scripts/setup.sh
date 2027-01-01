#!/bin/sh
# Checks the required tools, installs the Rust components and verifies the project.
set -eu
cd "$(dirname "$0")/.."

fail() { echo "error: $1" >&2; exit 1; }

command -v rustup >/dev/null || fail "rustup not found. Install it from https://rustup.rs"
xcrun -f lldb >/dev/null 2>&1 || fail "LLDB not found. Run: xcode-select --install"

rustup component add clippy rustfmt rust-analyzer rust-src
cargo build
cargo test
cargo clippy --all-targets

echo
echo "Setup complete. In Nova, install a Rust extension for completion and inline errors."
