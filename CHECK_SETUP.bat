@echo off
echo ========================================
echo  CHECKING YOUR SETUP
echo ========================================
echo.

echo Checking if MySQL Connector is installed...
if exist "C:\mysql-connector-cpp\lib64\mysqlcppconn-10-vs14.dll" (
    echo [OK] MySQL Connector v8.1+ found!
) else if exist "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" (
    echo [OK] MySQL Connector v8.0 found!
) else if exist "C:\mysql-connector-cpp\lib64\mysqlcppconn-9-vs14.dll" (
    echo [OK] MySQL Connector v8.0 found!
) else (
    echo [ERROR] MySQL Connector NOT found!
    echo Install from: https://dev.mysql.com/downloads/connector/cpp/
)
echo.

echo Checking if OpenSSL is installed...
if exist "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" (
    echo [OK] OpenSSL v3.x found!
) else if exist "C:\Program Files\OpenSSL-Win64\bin\libssl-1_1-x64.dll" (
    echo [OK] OpenSSL v1.x found!
) else (
    echo [ERROR] OpenSSL NOT found!
    echo Install from: https://slproweb.com/products/Win32OpenSSL.html
)
echo.

echo Checking if DLLs are in project root...
if exist "mysqlcppconn-10-vs14.dll" (
    echo [OK] mysqlcppconn-10-vs14.dll found!
) else if exist "mysqlcppconn-9-vs14.dll" (
    echo [OK] mysqlcppconn-9-vs14.dll found!
) else (
    echo [MISSING] MySQL Connector DLL NOT in project root!
    echo          Need: mysqlcppconn-10-vs14.dll OR mysqlcppconn-9-vs14.dll
)

if exist "libssl-3-x64.dll" (
    echo [OK] libssl-3-x64.dll found!
) else if exist "libssl-1_1-x64.dll" (
    echo [OK] libssl-1_1-x64.dll found!
) else (
    echo [MISSING] OpenSSL SSL DLL NOT in project root!
)

if exist "libcrypto-3-x64.dll" (
    echo [OK] libcrypto-3-x64.dll found!
) else if exist "libcrypto-1_1-x64.dll" (
    echo [OK] libcrypto-1_1-x64.dll found!
) else (
    echo [MISSING] OpenSSL Crypto DLL NOT in project root!
)

if exist "vcruntime140.dll" (
    echo [OK] vcruntime140.dll found!
) else (
    echo [MISSING] vcruntime140.dll NOT in project root!
)

if exist "msvcp140.dll" (
    echo [OK] msvcp140.dll found!
) else (
    echo [MISSING] msvcp140.dll NOT in project root!
)

if exist "config.ini" (
    echo [OK] config.ini found!
) else (
    echo [MISSING] config.ini NOT in project root!
)
echo.

echo ========================================
echo  XAMPP CHECK
echo ========================================
netstat -an | find "3306" > nul
if %errorlevel% equ 0 (
    echo [OK] MySQL is running on port 3306!
) else (
    echo [ERROR] MySQL is NOT running!
    echo Start XAMPP and click Start for MySQL!
)
echo.

echo ========================================
echo  SUMMARY
echo ========================================
echo.
echo If all show [OK], press Ctrl+F5 in VS2019!
echo If any show [MISSING] or [ERROR], run copy_dlls.bat first!
echo.
pause
