#!/usr/bin/env bash
# Build the Devrizz Games Windows edition from this repository via MSYS2 UCRT64.
set -euo pipefail

echo "=== [1/4] Installing MSYS2 build dependencies ==="
pacman -S --noconfirm --needed \
  mingw-w64-ucrt-x86_64-toolchain \
  mingw-w64-ucrt-x86_64-gtk4 \
  mingw-w64-ucrt-x86_64-libadwaita \
  mingw-w64-ucrt-x86_64-blueprint-compiler \
  mingw-w64-ucrt-x86_64-gettext \
  mingw-w64-ucrt-x86_64-itstool \
  mingw-w64-ucrt-x86_64-meson \
  mingw-w64-ucrt-x86_64-ninja \
  mingw-w64-ucrt-x86_64-pkgconf \
  mingw-w64-ucrt-x86_64-rust \
  git

echo "=== [2/4] Selecting project directory ==="
project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$project_dir"
build_dir="${BUILD_DIR:-builddir-windows}"
prefix="$project_dir/install"

echo "=== [3/4] Configuring optimized build ==="
if [ -f "$build_dir/meson-private/coredata.dat" ]; then
  meson setup --reconfigure "$build_dir" . \
    -Dprofile=Devel --buildtype=release --prefix="$prefix"
else
  meson setup "$build_dir" . \
    -Dprofile=Devel --buildtype=release --prefix="$prefix"
fi

echo "=== [4/4] Compiling optimized release ==="
meson compile -C "$build_dir"

echo "=== BUILD DONE ==="
ls -lh "$build_dir/src/gnome-sudoku.exe"
