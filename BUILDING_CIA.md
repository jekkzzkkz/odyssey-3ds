# Building the CIA

This is a starter build for an **original homebrew application**, not a port or emulator for a Nintendo Switch NSP.

## Requirements

Install the official devkitPro 3DS development tools, including devkitARM, libctru, and makerom. Build inside the devkitPro MSYS2 environment so `DEVKITPRO` and `DEVKITARM` are configured.

## Build

From this project folder:

```sh
make
make cia
```

The first command builds `odyssey-3ds.3dsx`. The second packages it as `odyssey-3ds.cia` using `makerom` and the generated SMDH metadata.

If the `makerom` command reports missing icon/banner metadata or unsupported arguments with your installed tool version, check the installed devkitPro 3DS examples and adapt the packaging command to that version. The CIA target is a build recipe, not proof that the resulting file has been tested on hardware.

## Notes

- This starter has a simple text screen only; it is not Super Mario Odyssey.
- The 30 FPS target is not guaranteed.
- Add only original or authorized assets to `assets/`.
- Do not put commercial NSP files in this project. A Switch NSP cannot be converted into a 3DS CIA by this tool.
