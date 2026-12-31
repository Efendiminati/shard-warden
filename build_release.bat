@echo off
setlocal
rem Builds only the game and links it against an already built Gorgon.
rem Set GORGON_DIR to the folder that holds GorgonConfig.cmake if it is not next to this repo.
cd /d "%~dp0"
if not defined GORGON_DIR set "GORGON_DIR=%~dp0..\Gorgon\build\WindowsTesting"
if not exist "%GORGON_DIR%\GorgonConfig.cmake" (
    echo GorgonConfig.cmake not found in "%GORGON_DIR%". Set GORGON_DIR.
    exit /b 1
)
cmake -S . -B build "-DGorgon_DIR=%GORGON_DIR%" "-DCMAKE_PREFIX_PATH=%GORGON_DIR%\vcpkg_installed\x64-windows-static" || exit /b 1
cmake --build build --config Release --parallel || exit /b 1
