@echo off
echo ========================================
echo  COPYING DLLs TO x64\Release
echo ========================================

REM Create Release folder if doesn't exist
if not exist "x64\Release" mkdir x64\Release

REM Copy config.ini
echo Copying config.ini...
copy config.ini x64\Release\ /Y

REM Copy MySQL Connector DLL
echo Copying MySQL Connector DLL...
copy "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" x64\Release\ /Y

REM Copy OpenSSL DLLs
echo Copying OpenSSL DLLs...
copy "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" x64\Release\ /Y
if %errorlevel% neq 0 copy "C:\Program Files\OpenSSL-Win64\bin\libssl-1_1-x64.dll" x64\Release\ /Y

copy "C:\Program Files\OpenSSL-Win64\bin\libcrypto-3-x64.dll" x64\Release\ /Y
if %errorlevel% neq 0 copy "C:\Program Files\OpenSSL-Win64\bin\libcrypto-1_1-x64.dll" x64\Release\ /Y

REM Copy Visual C++ Runtime DLLs
echo Copying VC++ Runtime DLLs...
copy "C:\Windows\System32\vcruntime140.dll" x64\Release\ /Y
copy "C:\Windows\System32\msvcp140.dll" x64\Release\ /Y

echo.
echo ========================================
echo  DONE! All files copied to x64\Release!
echo ========================================
echo.
echo Files in x64\Release:
dir x64\Release\*.dll x64\Release\*.ini

echo.
echo Now run: x64\Release\Workshop1_Danil.exe
pause
