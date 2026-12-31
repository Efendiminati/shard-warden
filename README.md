# Shard Warden

A turn-based grid roguelite built with the [Gorgon](https://github.com/Efendiminati/Gorgon) C++ framework. The world moves one turn each time you do. Bump enemies to attack: lethal hits pierce through and shatter them, non-lethal hits bounce you back. All sound effects and music are generated in code.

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

## Building

The engine is not part of this repo. You need a built or installed Gorgon (`find_package(Gorgon REQUIRED)`) and a C++17 compiler.

On Windows, `build_release.bat` uses `../Gorgon/build/WindowsTesting`; set `GORGON_DIR` to use another Gorgon build. With an installed Gorgon SDK:

```bash
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
```

The executable is written to `Bin/`. `ShardWarden --selftest` runs the game logic tests.
