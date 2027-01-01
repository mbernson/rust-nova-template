#!/bin/sh
# Renames the Cargo package. Usage: sh scripts/rename.sh <new-name>
set -eu
cd "$(dirname "$0")/.."

name="${1:-}"
if ! printf '%s' "$name" | LC_ALL=C awk 'NR > 1 || !/^[a-z][a-z0-9_-]*$/ { bad = 1 } END { exit bad || NR != 1 }'; then
    echo "usage: sh scripts/rename.sh <new-name>" >&2
    echo "Use lowercase letters, digits, '-' and '_', starting with a letter." >&2
    exit 1
fi

backup="$(mktemp -d)"
cp Cargo.toml Cargo.lock "$backup/"

# Only change the name in [package], not the one in [[bin]].
awk -v name="$name" '
    /^\[/ { in_package = ($0 == "[package]") }
    in_package && /^name[ \t]*=/ { $0 = "name = \"" name "\"" }
    { print }
' "$backup/Cargo.toml" > Cargo.toml

# Updates Cargo.lock, and restores both files if Cargo cannot build with the new name.
if ! cargo check --quiet; then
    cp "$backup/Cargo.toml" "$backup/Cargo.lock" .
    echo "error: rename failed, Cargo.toml and Cargo.lock restored" >&2
    exit 1
fi

echo "Renamed package to $name"
