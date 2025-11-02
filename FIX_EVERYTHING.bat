@echo off
COLOR 0A
echo ========================================
echo  AUTOMATIC FIX FOR ERROR 2059
echo ========================================
echo.

echo [1/5] Checking installations...
echo.

REM Check MySQL Connector
if not exist "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" (
    echo ERROR: MySQL Connector C++ 8.0 vs14 NOT installed!
    echo.
    echo Please install from:
    echo https://dev.mysql.com/downloads/connector/cpp/
    echo.
    echo Choose: Windows ^(x86, 64-bit^), MSI Installer
    echo Version: 8.0.x for Visual Studio 2015-2019 ^(vs14^)
    pause
    exit
)
echo [OK] MySQL Connector installed!

REM Check OpenSSL
if not exist "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" if not exist "C:\Program Files\OpenSSL-Win64\bin\libssl-1_1-x64.dll" (
    echo ERROR: OpenSSL NOT installed!
    echo.
    echo Please install from:
    echo https://slproweb.com/products/Win32OpenSSL.html
    echo Choose: Win64 OpenSSL v3.x.x ^(248MB FULL version^)
    pause
    exit
)
echo [OK] OpenSSL installed!

echo.
echo [2/5] Copying MySQL Connector DLL...
copy "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" . /Y > nul 2>&1
if %errorlevel% equ 0 (echo [OK] mysqlcppconn-9-vs14.dll copied!) else (echo [FAIL] Could not copy MySQL Connector DLL!)

echo.
echo [3/5] Copying OpenSSL DLLs...
copy "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" . /Y > nul 2>&1
if %errorlevel% neq 0 copy "C:\Program Files\OpenSSL-Win64\bin\libssl-1_1-x64.dll" . /Y > nul 2>&1
if %errorlevel% equ 0 (echo [OK] OpenSSL SSL DLL copied!) else (echo [FAIL] Could not copy SSL DLL!)

copy "C:\Program Files\OpenSSL-Win64\bin\libcrypto-3-x64.dll" . /Y > nul 2>&1
if %errorlevel% neq 0 copy "C:\Program Files\OpenSSL-Win64\bin\libcrypto-1_1-x64.dll" . /Y > nul 2>&1
if %errorlevel% equ 0 (echo [OK] OpenSSL Crypto DLL copied!) else (echo [FAIL] Could not copy Crypto DLL!)

echo.
echo [4/5] Copying Visual C++ Runtime DLLs...
copy "C:\Windows\System32\vcruntime140.dll" . /Y > nul 2>&1
if %errorlevel% equ 0 (echo [OK] vcruntime140.dll copied!) else (echo [WARN] vcruntime140.dll not copied - you may need VC++ Redistributable!)

copy "C:\Windows\System32\msvcp140.dll" . /Y > nul 2>&1
if %errorlevel% equ 0 (echo [OK] msvcp140.dll copied!) else (echo [WARN] msvcp140.dll not copied - you may need VC++ Redistributable!)

copy "C:\Windows\System32\vcruntime140_1.dll" . /Y > nul 2>&1
if %errorlevel% equ 0 (echo [OK] vcruntime140_1.dll copied!)

echo.
echo [5/5] Verifying config.ini...
if exist "config.ini" (
    echo [OK] config.ini exists!
) else (
    echo [CREATING] config.ini...
    echo [Database] > config.ini
    echo DB_HOST=localhost >> config.ini
    echo DB_USER=root >> config.ini
    echo DB_PASSWORD= >> config.ini
    echo DB_NAME=designer_retail_db >> config.ini
    echo DB_PORT=3306 >> config.ini
    echo [System] >> config.ini
    echo COMPANY_NAME=Designer Retail Management System >> config.ini
    echo [OK] config.ini created!
)

echo.
echo ========================================
echo  CHECKING XAMPP MYSQL
echo ========================================
netstat -an | find "3306" > nul
if %errorlevel% equ 0 (
    echo [OK] MySQL is running on port 3306!
) else (
    echo [ERROR] MySQL is NOT running!
    echo.
    echo SOLUTION:
    echo 1. Open XAMPP Control Panel
    echo 2. Click "Start" for MySQL
    echo 3. Wait for green status
    echo 4. Run this script again
    pause
    exit
)

echo.
echo ========================================
echo  SUMMARY
echo ========================================
echo.
dir *.dll 2>nul | find "dll" > nul
if %errorlevel% equ 0 (
    echo [OK] DLL files found in project root!
    echo.
    dir *.dll *.ini
    echo.
    echo ========================================
    echo  ALL SET! Press Ctrl+F5 in VS2019!
    echo ========================================
) else (
    echo [ERROR] DLL files not copied successfully!
    echo Please check error messages above.
)
echo.
pause
