@echo off
chcp 65001 >nul 2>&1
color 0A
title 🔧 FIX ERROR 2059 - Automated DLL Copy

echo.
echo ═══════════════════════════════════════════════════════════
echo   🔧 FIX ERROR 2059 - AUTOMATED DLL COPY
echo ═══════════════════════════════════════════════════════════
echo.

echo 📋 This script will:
echo    1. Find your Workshop1_Danil.exe location
echo    2. Copy ALL required DLLs next to it
echo    3. Verify everything is in place
echo.
echo Press any key to start...
pause >nul

echo.
echo ═══════════════════════════════════════════════════════════
echo   🔍 STEP 1: Finding your .exe file...
echo ═══════════════════════════════════════════════════════════
echo.

REM Try to find the .exe in common locations
set "EXE_FOUND=0"
set "EXE_PATH="

REM Check x64\Release
if exist "x64\Release\Workshop1_Danil.exe" (
    set "EXE_PATH=x64\Release"
    set "EXE_FOUND=1"
    echo ✅ FOUND: x64\Release\Workshop1_Danil.exe
    goto :found_exe
)

REM Check x64\Debug
if exist "x64\Debug\Workshop1_Danil.exe" (
    set "EXE_PATH=x64\Debug"
    set "EXE_FOUND=1"
    echo ✅ FOUND: x64\Debug\Workshop1_Danil.exe
    goto :found_exe
)

REM Check Release
if exist "Release\Workshop1_Danil.exe" (
    set "EXE_PATH=Release"
    set "EXE_FOUND=1"
    echo ✅ FOUND: Release\Workshop1_Danil.exe
    goto :found_exe
)

REM Check Debug
if exist "Debug\Workshop1_Danil.exe" (
    set "EXE_PATH=Debug"
    set "EXE_FOUND=1"
    echo ✅ FOUND: Debug\Workshop1_Danil.exe
    goto :found_exe
)

REM Check project root
if exist "Workshop1_Danil.exe" (
    set "EXE_PATH=."
    set "EXE_FOUND=1"
    echo ✅ FOUND: Workshop1_Danil.exe (in project root)
    goto :found_exe
)

REM Not found
echo ❌ ERROR: Cannot find Workshop1_Danil.exe
echo.
echo Please build your project first in VS2019:
echo    1. Open Workshop1_Danil.sln
echo    2. Build → Rebuild Solution
echo    3. Run this script again
echo.
pause
exit /b 1

:found_exe
echo.
echo ═══════════════════════════════════════════════════════════
echo   📂 STEP 2: Copying DLL files...
echo ═══════════════════════════════════════════════════════════
echo.

set "COPIED=0"
set "FAILED=0"

REM MySQL Connector C++ DLL (Check for version 10 first, then version 9)
if exist "C:\mysql-connector-cpp\lib64\mysqlcppconn-10-vs14.dll" (
    echo Copying mysqlcppconn-10-vs14.dll (MySQL 8.1+)...
    copy /Y "C:\mysql-connector-cpp\lib64\mysqlcppconn-10-vs14.dll" "%EXE_PATH%\" >nul 2>&1
    if %errorlevel% equ 0 (
        echo    ✅ mysqlcppconn-10-vs14.dll
        set /a COPIED+=1
    ) else (
        echo    ❌ FAILED to copy mysqlcppconn-10-vs14.dll
        set /a FAILED+=1
    )
) else if exist "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" (
    echo Copying mysqlcppconn-9-vs14.dll (MySQL 8.0)...
    copy /Y "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" "%EXE_PATH%\" >nul 2>&1
    if %errorlevel% equ 0 (
        echo    ✅ mysqlcppconn-9-vs14.dll
        set /a COPIED+=1
    ) else (
        echo    ❌ FAILED to copy mysqlcppconn-9-vs14.dll
        set /a FAILED+=1
    )
) else if exist "C:\mysql-connector-cpp\lib64\mysqlcppconn-9-vs14.dll" (
    echo Copying mysqlcppconn-9-vs14.dll (MySQL 8.0)...
    copy /Y "C:\mysql-connector-cpp\lib64\mysqlcppconn-9-vs14.dll" "%EXE_PATH%\" >nul 2>&1
    if %errorlevel% equ 0 (
        echo    ✅ mysqlcppconn-9-vs14.dll
        set /a COPIED+=1
    ) else (
        echo    ❌ FAILED to copy mysqlcppconn-9-vs14.dll
        set /a FAILED+=1
    )
) else (
    echo    ⚠️  MySQL Connector DLL NOT FOUND!
    echo       Looked for: mysqlcppconn-10-vs14.dll or mysqlcppconn-9-vs14.dll
    set /a FAILED+=1
)

REM OpenSSL DLLs
if exist "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" (
    echo Copying libssl-3-x64.dll...
    copy /Y "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" "%EXE_PATH%\" >nul 2>&1
    if %errorlevel% equ 0 (
        echo    ✅ libssl-3-x64.dll
        set /a COPIED+=1
    ) else (
        echo    ❌ FAILED to copy libssl-3-x64.dll
        set /a FAILED+=1
    )
) else (
    echo    ⚠️  libssl-3-x64.dll NOT FOUND in OpenSSL installation
    set /a FAILED+=1
)

if exist "C:\Program Files\OpenSSL-Win64\bin\libcrypto-3-x64.dll" (
    echo Copying libcrypto-3-x64.dll...
    copy /Y "C:\Program Files\OpenSSL-Win64\bin\libcrypto-3-x64.dll" "%EXE_PATH%\" >nul 2>&1
    if %errorlevel% equ 0 (
        echo    ✅ libcrypto-3-x64.dll
        set /a COPIED+=1
    ) else (
        echo    ❌ FAILED to copy libcrypto-3-x64.dll
        set /a FAILED+=1
    )
) else (
    echo    ⚠️  libcrypto-3-x64.dll NOT FOUND in OpenSSL installation
    set /a FAILED+=1
)

REM Visual C++ Runtime DLLs
echo.
echo Checking for Visual C++ Runtime DLLs...

set "VCRUNTIME_FOUND=0"
if exist "C:\Windows\System32\vcruntime140.dll" (
    copy /Y "C:\Windows\System32\vcruntime140.dll" "%EXE_PATH%\" >nul 2>&1
    if %errorlevel% equ 0 (
        echo    ✅ vcruntime140.dll
        set /a COPIED+=1
        set "VCRUNTIME_FOUND=1"
    )
)

if exist "C:\Windows\System32\msvcp140.dll" (
    copy /Y "C:\Windows\System32\msvcp140.dll" "%EXE_PATH%\" >nul 2>&1
    if %errorlevel% equ 0 (
        echo    ✅ msvcp140.dll
        set /a COPIED+=1
    )
)

if %VCRUNTIME_FOUND% equ 0 (
    echo    ⚠️  vcruntime140.dll not found in System32
    echo    You may need to install Visual C++ Redistributable 2019
    set /a FAILED+=1
)

REM Copy config.ini
if exist "config.ini" (
    echo.
    echo Copying config.ini...
    copy /Y "config.ini" "%EXE_PATH%\" >nul 2>&1
    if %errorlevel% equ 0 (
        echo    ✅ config.ini
        set /a COPIED+=1
    )
) else (
    echo    ⚠️  config.ini not found in project root
)

echo.
echo ═══════════════════════════════════════════════════════════
echo   ✅ STEP 3: Verification
echo ═══════════════════════════════════════════════════════════
echo.

echo 📊 Copy Results:
echo    ✅ Successfully copied: %COPIED% files
echo    ❌ Failed/Missing: %FAILED% files
echo.

REM List all DLLs in exe directory
echo 📂 Files in %EXE_PATH%:
dir "%EXE_PATH%\*.dll" /b 2>nul
dir "%EXE_PATH%\config.ini" /b 2>nul

echo.
echo ═══════════════════════════════════════════════════════════

if %FAILED% gtr 0 (
    echo   ⚠️  SOME FILES ARE MISSING!
    echo ═══════════════════════════════════════════════════════════
    echo.
    echo 🔧 MANUAL FIX REQUIRED:
    echo.
    echo 1. Install MySQL Connector C++ 8.0 (vs14):
    echo    https://dev.mysql.com/downloads/connector/cpp/
    echo    Location: C:\Program Files\MySQL\MySQL Connector C++ 8.0\
    echo.
    echo 2. Install OpenSSL Win64 (FULL 248MB version):
    echo    https://slproweb.com/products/Win32OpenSSL.html
    echo    Location: C:\Program Files\OpenSSL-Win64\
    echo.
    echo 3. Install Visual C++ Redistributable 2019 x64:
    echo    https://aka.ms/vs/17/release/vc_redist.x64.exe
    echo.
    echo 4. Run this script again after installing
    echo.
) else (
    echo   ✅ ALL DONE! READY TO RUN!
    echo ═══════════════════════════════════════════════════════════
    echo.
    echo 🎯 NEXT STEPS:
    echo    1. Make sure XAMPP MySQL is running
    echo    2. Run your program: %EXE_PATH%\Workshop1_Danil.exe
    echo.
    echo Or run directly from VS2019:
    echo    Press Ctrl+F5 (Run Without Debugging)
    echo.
)

pause
