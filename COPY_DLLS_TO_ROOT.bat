@echo off
chcp 65001 >nul 2>&1
color 0B
title 📂 Copy DLLs to PROJECT ROOT (For VS2019)

echo.
echo ═══════════════════════════════════════════════════════════
echo   📂 COPY DLLs TO PROJECT ROOT
echo   (So VS2019 can find them when you press F5/Ctrl+F5)
echo ═══════════════════════════════════════════════════════════
echo.

echo 🔍 Why do you need this?
echo    - When you run .exe directly: Works! (DLLs are with .exe)
echo    - When you run from VS2019 (F5): Fails! (DLLs not in project root)
echo.
echo 💡 Solution:
echo    Copy DLLs to PROJECT ROOT so VS2019 can find them!
echo.

pause

echo.
echo ═══════════════════════════════════════════════════════════
echo   📋 Copying DLLs to project root...
echo ═══════════════════════════════════════════════════════════
echo.

set "COPIED=0"
set "FAILED=0"

REM MySQL Connector C++ DLL (Check for version 10 first, then version 9)
if exist "C:\mysql-connector-cpp\lib64\mysqlcppconn-10-vs14.dll" (
    echo [1/6] Copying mysqlcppconn-10-vs14.dll (MySQL 8.1+)...
    copy /Y "C:\mysql-connector-cpp\lib64\mysqlcppconn-10-vs14.dll" . >nul 2>&1
    if %errorlevel% equ 0 (
        echo       ✅ mysqlcppconn-10-vs14.dll
        set /a COPIED+=1
    ) else (
        echo       ❌ FAILED
        set /a FAILED+=1
    )
) else if exist "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" (
    echo [1/6] Copying mysqlcppconn-9-vs14.dll (MySQL 8.0)...
    copy /Y "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" . >nul 2>&1
    if %errorlevel% equ 0 (
        echo       ✅ mysqlcppconn-9-vs14.dll
        set /a COPIED+=1
    ) else (
        echo       ❌ FAILED
        set /a FAILED+=1
    )
) else if exist "C:\mysql-connector-cpp\lib64\mysqlcppconn-9-vs14.dll" (
    echo [1/6] Copying mysqlcppconn-9-vs14.dll (MySQL 8.0)...
    copy /Y "C:\mysql-connector-cpp\lib64\mysqlcppconn-9-vs14.dll" . >nul 2>&1
    if %errorlevel% equ 0 (
        echo       ✅ mysqlcppconn-9-vs14.dll
        set /a COPIED+=1
    ) else (
        echo       ❌ FAILED
        set /a FAILED+=1
    )
) else (
    echo [1/6] ❌ MySQL Connector DLL NOT FOUND!
    echo       Looked for: mysqlcppconn-10-vs14.dll or mysqlcppconn-9-vs14.dll
    echo       Common paths checked:
    echo       - C:\mysql-connector-cpp\lib64\
    echo       - C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\
    set /a FAILED+=1
)

REM OpenSSL DLLs
if exist "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" (
    echo [2/6] Copying libssl-3-x64.dll...
    copy /Y "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" . >nul 2>&1
    if %errorlevel% equ 0 (
        echo       ✅ libssl-3-x64.dll
        set /a COPIED+=1
    ) else (
        echo       ❌ FAILED
        set /a FAILED+=1
    )
) else (
    echo [2/6] ❌ libssl-3-x64.dll NOT FOUND on your computer
    set /a FAILED+=1
)

if exist "C:\Program Files\OpenSSL-Win64\bin\libcrypto-3-x64.dll" (
    echo [3/6] Copying libcrypto-3-x64.dll...
    copy /Y "C:\Program Files\OpenSSL-Win64\bin\libcrypto-3-x64.dll" . >nul 2>&1
    if %errorlevel% equ 0 (
        echo       ✅ libcrypto-3-x64.dll
        set /a COPIED+=1
    ) else (
        echo       ❌ FAILED
        set /a FAILED+=1
    )
) else (
    echo [3/6] ❌ libcrypto-3-x64.dll NOT FOUND on your computer
    set /a FAILED+=1
)

REM Visual C++ Runtime DLLs
if exist "C:\Windows\System32\vcruntime140.dll" (
    echo [4/6] Copying vcruntime140.dll...
    copy /Y "C:\Windows\System32\vcruntime140.dll" . >nul 2>&1
    if %errorlevel% equ 0 (
        echo       ✅ vcruntime140.dll
        set /a COPIED+=1
    ) else (
        echo       ❌ FAILED
        set /a FAILED+=1
    )
) else (
    echo [4/6] ❌ vcruntime140.dll NOT FOUND
    set /a FAILED+=1
)

if exist "C:\Windows\System32\msvcp140.dll" (
    echo [5/6] Copying msvcp140.dll...
    copy /Y "C:\Windows\System32\msvcp140.dll" . >nul 2>&1
    if %errorlevel% equ 0 (
        echo       ✅ msvcp140.dll
        set /a COPIED+=1
    ) else (
        echo       ❌ FAILED
        set /a FAILED+=1
    )
) else (
    echo [5/6] ❌ msvcp140.dll NOT FOUND
    set /a FAILED+=1
)

REM config.ini already in root, just verify
if exist "config.ini" (
    echo [6/6] ✅ config.ini (already in project root)
    set /a COPIED+=1
) else (
    echo [6/6] ⚠️  config.ini NOT FOUND in project root
    set /a FAILED+=1
)

echo.
echo ═══════════════════════════════════════════════════════════
echo   📊 RESULTS
echo ═══════════════════════════════════════════════════════════
echo.
echo   ✅ Successfully copied: %COPIED% files
echo   ❌ Failed/Missing: %FAILED% files
echo.

if %FAILED% gtr 0 (
    echo ⚠️  SOME FILES ARE MISSING!
    echo.
    echo Install missing components:
    echo   1. MySQL Connector C++ 8.0 - https://dev.mysql.com/downloads/connector/cpp/
    echo   2. OpenSSL Win64 v3.x - https://slproweb.com/products/Win32OpenSSL.html
    echo   3. Visual C++ 2019 x64 - https://aka.ms/vs/17/release/vc_redist.x64.exe
    echo.
) else (
    echo ✅ ALL DONE!
    echo.
    echo 🎯 Now you can run from VS2019:
    echo    1. Open Workshop1_Danil.sln
    echo    2. Press Ctrl+F5 (Run Without Debugging)
    echo    3. It works! ✅
    echo.
)

echo ═══════════════════════════════════════════════════════════
echo.
echo 📂 Files now in project root:
dir *.dll /b 2>nul
dir config.ini /b 2>nul

echo.
pause
