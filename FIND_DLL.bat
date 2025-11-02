@echo off
echo ========================================
echo  FINDING WHERE YOUR .exe AND DLLs ARE
echo ========================================
echo.

echo [1] Finding your .exe file location...
echo.
if exist "x64\Release\Workshop1_Danil.exe" (
    echo FOUND: x64\Release\Workshop1_Danil.exe
    set EXEDIR=x64\Release
) else if exist "x64\Debug\Workshop1_Danil.exe" (
    echo FOUND: x64\Debug\Workshop1_Danil.exe
    set EXEDIR=x64\Debug
) else if exist "Release\Workshop1_Danil.exe" (
    echo FOUND: Release\Workshop1_Danil.exe
    set EXEDIR=Release
) else if exist "Debug\Workshop1_Danil.exe" (
    echo FOUND: Debug\Workshop1_Danil.exe
    set EXEDIR=Debug
) else (
    echo NOT FOUND: Have you built the project yet?
    echo Build the project first in VS2019!
    pause
    exit
)

echo.
echo [2] Checking what files are WITH your .exe...
echo.
dir "%EXEDIR%\*.dll" 2>nul | find "dll"
if %errorlevel% neq 0 echo NO DLL FILES FOUND - This is the problem!
echo.
dir "%EXEDIR%\config.ini" 2>nul
if %errorlevel% neq 0 echo config.ini NOT FOUND - Need to copy it!

echo.
echo [3] Checking if MySQL Connector DLL exists on your computer...
echo.
if exist "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" (
    echo YES! Found at: C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\
    echo This DLL EXISTS but is NOT in your .exe folder!
) else (
    echo NOT FOUND: MySQL Connector C++ might not be installed correctly
)

echo.
echo [4] Checking if OpenSSL DLLs exist on your computer...
echo.
if exist "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" (
    echo YES! Found OpenSSL v3.x at: C:\Program Files\OpenSSL-Win64\bin\
) else if exist "C:\Program Files\OpenSSL-Win64\bin\libssl-1_1-x64.dll" (
    echo YES! Found OpenSSL v1.x at: C:\Program Files\OpenSSL-Win64\bin\
) else (
    echo NOT FOUND: OpenSSL might not be installed
)

echo.
echo ========================================
echo  SOLUTION
echo ========================================
echo.
echo Your .exe is in: %EXEDIR%
echo.
echo The DLLs exist on your computer but are NOT with your .exe!
echo.
echo COPY THESE FILES TO %EXEDIR%:
echo.
echo 1. From: C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\
echo    Copy: mysqlcppconn-9-vs14.dll
echo.
echo 2. From: C:\Program Files\OpenSSL-Win64\bin\
echo    Copy: libssl-3-x64.dll and libcrypto-3-x64.dll
echo.
echo 3. From: C:\Windows\System32\
echo    Copy: vcruntime140.dll and msvcp140.dll
echo.
echo 4. From: Project root
echo    Copy: config.ini
echo.
echo OR just run: copy_to_my_exe.bat
echo.
pause

REM Create custom copy script
echo @echo off > copy_to_my_exe.bat
echo echo Copying DLLs to %EXEDIR%... >> copy_to_my_exe.bat
echo copy "C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-9-vs14.dll" %EXEDIR%\ /Y >> copy_to_my_exe.bat
echo copy "C:\Program Files\OpenSSL-Win64\bin\libssl-3-x64.dll" %EXEDIR%\ /Y >> copy_to_my_exe.bat
echo if %%errorlevel%% neq 0 copy "C:\Program Files\OpenSSL-Win64\bin\libssl-1_1-x64.dll" %EXEDIR%\ /Y >> copy_to_my_exe.bat
echo copy "C:\Program Files\OpenSSL-Win64\bin\libcrypto-3-x64.dll" %EXEDIR%\ /Y >> copy_to_my_exe.bat
echo if %%errorlevel%% neq 0 copy "C:\Program Files\OpenSSL-Win64\bin\libcrypto-1_1-x64.dll" %EXEDIR%\ /Y >> copy_to_my_exe.bat
echo copy "C:\Windows\System32\vcruntime140.dll" %EXEDIR%\ /Y >> copy_to_my_exe.bat
echo copy "C:\Windows\System32\msvcp140.dll" %EXEDIR%\ /Y >> copy_to_my_exe.bat
echo copy config.ini %EXEDIR%\ /Y >> copy_to_my_exe.bat
echo echo DONE! All files copied to %EXEDIR%! >> copy_to_my_exe.bat
echo pause >> copy_to_my_exe.bat

echo.
echo Created: copy_to_my_exe.bat
echo Run this to copy DLLs to your .exe location!
