@echo off
echo ========================================
echo  COPYING DLLs TO PROJECT ROOT
echo ========================================

REM Copy MySQL Connector DLL
echo Copying MySQL Connector DLL...
copy "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" . /Y
if %errorlevel% neq 0 echo ERROR: MySQL Connector DLL not found!

REM Copy OpenSSL DLLs
echo Copying OpenSSL DLLs...
copy "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" . /Y
if %errorlevel% neq 0 copy "C:\Program Files\OpenSSL-Win64\bin\libssl-1_1-x64.dll" . /Y

copy "C:\Program Files\OpenSSL-Win64\bin\libcrypto-3-x64.dll" . /Y
if %errorlevel% neq 0 copy "C:\Program Files\OpenSSL-Win64\bin\libcrypto-1_1-x64.dll" . /Y

REM Copy Visual C++ Runtime DLLs
echo Copying VC++ Runtime DLLs...
copy "C:\Windows\System32\vcruntime140.dll" . /Y
copy "C:\Windows\System32\msvcp140.dll" . /Y

echo.
echo ========================================
echo  DONE! All DLLs copied!
echo ========================================
echo.
echo Files in this folder:
dir *.dll *.ini

echo.
echo Press F5 in VS2019 to run your program!
pause
