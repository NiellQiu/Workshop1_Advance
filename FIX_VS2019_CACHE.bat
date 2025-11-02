@echo off
echo ╔═══════════════════════════════════════════════════════════════════════════════╗
echo ║                                                                               ║
echo ║                 🔧 FIX VISUAL STUDIO 2019 CACHE 🔧                           ║
echo ║                                                                               ║
echo ╚═══════════════════════════════════════════════════════════════════════════════╝
echo.
echo This script will clean Visual Studio cache to fix C2084 error
echo.
pause

echo.
echo [1/5] Closing Visual Studio instances...
taskkill /F /IM devenv.exe 2>nul
if %errorlevel% equ 0 (
    echo ✅ Visual Studio closed
) else (
    echo ℹ️  No Visual Studio instances running
)
timeout /t 2 >nul

echo.
echo [2/5] Deleting .vs folder (hidden cache)...
if exist ".vs" (
    rmdir /s /q ".vs"
    echo ✅ Deleted .vs folder
) else (
    echo ℹ️  No .vs folder found
)

echo.
echo [3/5] Deleting x64 build folders...
if exist "x64" (
    rmdir /s /q "x64"
    echo ✅ Deleted x64 folder
) else (
    echo ℹ️  No x64 folder found
)

echo.
echo [4/5] Deleting Debug/Release folders...
if exist "Debug" rmdir /s /q "Debug"
if exist "Release" rmdir /s /q "Release"
echo ✅ Build folders cleaned

echo.
echo [5/5] Deleting .suo and .user files...
del /s /q *.suo 2>nul
del /s /q *.user 2>nul
del /s /q *.ipch 2>nul
del /s /q *.pch 2>nul
echo ✅ Cache files deleted

echo.
echo ╔═══════════════════════════════════════════════════════════════════════════════╗
echo ║                                                                               ║
echo ║                          ✅ CACHE CLEARED! ✅                                ║
echo ║                                                                               ║
echo ╚═══════════════════════════════════════════════════════════════════════════════╝
echo.
echo NOW DO THIS:
echo.
echo 1. Open Visual Studio 2019
echo 2. Open Workshop1_Danil.sln
echo 3. Press Ctrl+Shift+B (Rebuild Solution)
echo.
echo The C2084 error should be GONE! ✅
echo.
pause
