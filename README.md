# Shard Warden

A turn-based grid roguelite built with the [Gorgon](https://github.com/darkgazeorg/Gorgon) C++ framework. The world moves one turn each time you do. Bump enemies to attack: lethal hits pierce through and shatter them, non-lethal hits bounce you back. All sound effects and music are generated in code.

## Controls

| Key | Action |
| --- | --- |
| WASD / arrows | Move, bump to attack |
| Space | Wait a turn and fire |
| 1 / 2 / 3 | Pick a stat or upgrade |
| Tab | Level-up auto-pick mode |
| Enter | Auto-pick this level-up |
| R | New run |
| M / N | Mute all / toggle music |
| Esc | Quit |

## Windows download

Get `Shard-Warden-1.0.0-windows-x86_64.zip` from the [releases page](https://github.com/Efendiminati/shard-warden/releases), unzip it and run `ShardWarden.exe`. Needs 64-bit Windows 10 or 11 and a graphics driver with Vulkan support. The file is not code-signed, so SmartScreen may show a warning on first start.

## Linux download

Get `Shard-Warden-1.0.0-linux-x86_64.tar.gz` from the [releases page](https://github.com/Efendiminati/shard-warden/releases), then:

```bash
tar xzf Shard-Warden-1.0.0-linux-x86_64.tar.gz
cd Shard-Warden-1.0.0-linux-x86_64
./ShardWarden
```

Needs glibc 2.39 or newer (Ubuntu 24.04, Debian 13, Fedora 40), a Vulkan driver, X11 or XWayland, and PulseAudio or PipeWire. The packages to install are listed in the `README.txt` inside the archive.

## Building

The engine is not part of this repo. You need a built or installed Gorgon (`find_package(Gorgon REQUIRED)`) and a C++17 compiler.

On Windows, `build_release.bat` uses `../Gorgon/build/WindowsTesting`; set `GORGON_DIR` to use another Gorgon build. With an installed Gorgon SDK:

```bash
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
```

The executable is written to `Bin/`. `ShardWarden --selftest` runs the game logic tests.

On Ubuntu 24.04 the distro has no CMake config for FLAC and Ogg, which Gorgon's package asks for. Empty files are enough:

```bash
mkdir -p ~/gorgon-stubs && touch ~/gorgon-stubs/{FLACConfig,OggConfig}.cmake
cmake -B build -DCMAKE_BUILD_TYPE=Release -DFLAC_DIR=$HOME/gorgon-stubs -DOgg_DIR=$HOME/gorgon-stubs
```
