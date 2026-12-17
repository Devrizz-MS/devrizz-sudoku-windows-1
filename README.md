# GNOME Sudoku for Windows — Devrizz Games Edition

A Windows build of [GNOME Sudoku](https://gitlab.gnome.org/GNOME/gnome-sudoku),
prepared and visually enhanced by Devrizz Games. The original game is by the
GNOME Project and its contributors; this is a modified Windows edition, not an
independently authored Sudoku game.

![GNOME Sudoku game board](data/screenshot.png)

## Run

1. Build the project with MSYS2 UCRT64 (instructions below).
2. Double-click `Run GNOME Sudoku.bat`.

The launcher expects MSYS2 at `C:\msys64` and a successful build in
`builddir-windows`.

## Build on Windows

Install [MSYS2](https://www.msys2.org/), open its UCRT64 terminal, change to
this repository, and run:

```sh
bash build-windows.sh
```

The script installs the required UCRT64 packages and creates an optimized
Meson build in `builddir-windows`. Override the build folder with `BUILD_DIR`
if needed. To build manually:

```sh
meson setup builddir-windows . -Dprofile=Devel --buildtype=release
meson compile -C builddir-windows
```

## Windows runtime

The executable dynamically links to GTK 4, libadwaita, and other MSYS2 UCRT64
libraries. The MSYS2 UCRT64 runtime must be installed to run this source build.
For a portable release, download the packaged Windows ZIP from the Releases
page and run its included launcher.

## Credits and license

GNOME Sudoku is distributed under
[GPL-3.0-or-later](COPYING). Copyright and upstream author notices are retained.
Devrizz Games’ work here is the Windows build configuration, packaging,
branding, and local visual enhancements.

## Windows edition developer

This Windows edition is developed by **Muhammad Muzammil Sarfraz (MS)** for
**Devrizz Games**.

- Developer: [Muhammad Muzammil Sarfraz (MS)](https://www.linkedin.com/in/muzammil-sarfraz)
- Company: [Devrizz Digitals](https://www.linkedin.com/in/devrizz-digitals)
