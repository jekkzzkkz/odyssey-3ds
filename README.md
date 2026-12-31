# Odyssey 3DS — homebrew research project

An original, low-poly 3D platformer prototype targeting the **New Nintendo 3DS**.
This is not an official Nintendo project and does not contain assets or code from
Super Mario Odyssey. It is a clean-room homebrew project exploring similar
high-level ideas (3D platforming, a throwable companion, collectibles and small
levels) using original code and assets.

## Build requirements

- A computer running Windows, Linux or macOS
- devkitPro with the 3DS development tools (`devkitARM`, `libctru`)
- `make`

Install the 3DS toolchain using the official devkitPro instructions:
https://devkitpro.org/wiki/Getting_Started

## Build

Open a terminal in this folder and run:

```sh
make
```

If the toolchain is installed and configured, this produces `odyssey-3ds.3dsx`
and `odyssey-3ds.elf`.

## Current prototype

- New 3DS homebrew application entry point
- Basic top-screen status display
- Circle Pad / D-pad input reading
- A clean starting point for adding a low-poly 3D renderer

## Planned milestones

1. Add a citro3D renderer and draw a test mesh.
2. Add a simple low-poly player character and third-person camera.
3. Add movement, jumping and collision.
4. Add an original throwable companion mechanic.
5. Add a small test kingdom with collectibles.
6. Profile and optimize specifically for New Nintendo 3DS.

## Important limitations

A complete port of the commercial Nintendo Switch game is not a realistic
one-click conversion. The Switch and New 3DS use very different hardware and
software. This repository is an original homebrew reimplementation prototype;
use only assets you created or have permission to use.
