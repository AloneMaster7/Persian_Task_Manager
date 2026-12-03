@echo off
setlocal EnableExtensions DisableDelayedExpansion

rem ============================================================
rem Persian Task Manager v1.4.1
rem MSYS2 UCRT64 build with an embedded icon resource.
rem Put icon.ico beside this file before building.
rem ============================================================

set "PROJECT_DIR=%~dp0"
set "MSYS2_ROOT=C:\msys64"
set "UCRT64_BIN=%MSYS2_ROOT%\ucrt64\bin"
set "GXX=%UCRT64_BIN%\g++.exe"
set "WINDRES=%UCRT64_BIN%\windres.exe"

if not exist "%GXX%" (
    echo [ERROR] UCRT64 compiler was not found:
    echo         "%GXX%"
    echo Install the MSYS2 UCRT64 GCC toolchain.
    pause
    exit /b 1
)

if not exist "%WINDRES%" (
    echo [ERROR] UCRT64 windres.exe was not found:
    echo         "%WINDRES%"
    echo Install the MSYS2 UCRT64 binutils package.
    echo In the UCRT64 terminal, run:
    echo   pacman -S --needed mingw-w64-ucrt-x86_64-binutils
    pause
    exit /b 1
)

if not exist "%PROJECT_DIR%TaskManager.cpp" (
    echo [ERROR] TaskManager.cpp was not found beside build.bat.
    pause
    exit /b 1
)

if not exist "%PROJECT_DIR%app_icon.rc" (
    echo [ERROR] app_icon.rc was not found beside build.bat.
    pause
    exit /b 1
)

if not exist "%PROJECT_DIR%icon.ico" (
    echo [ERROR] icon.ico was not found.
    echo Place your icon.ico in the same folder as build.bat.
    echo The icon is required and will be embedded into the EXE.
    pause
    exit /b 1
)

rem Isolate PATH to prevent DLL conflicts with MSYS, MINGW64 or other tools.
set "PATH=%UCRT64_BIN%;%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\Wbem"

rem Compile the .rc file while the project folder is the working directory,
rem so the relative path "icon.ico" resolves beside app_icon.rc.
echo.
echo [INFO] Embedding icon.ico into the executable...
pushd "%PROJECT_DIR%"
if errorlevel 1 (
    echo [ERROR] Could not enter the project directory.
    pause
    exit /b 1
)

"%WINDRES%" -i "app_icon.rc" -o "app_icon_resource.o" --output-format=coff
set "RESOURCE_RESULT=%ERRORLEVEL%"
popd

if not "%RESOURCE_RESULT%"=="0" (
    echo.
    echo [ERROR] Icon resource compilation failed.
    echo Check that icon.ico is a valid Windows .ico file.
    del /q "%PROJECT_DIR%app_icon_resource.o" 2>nul
    pause
    exit /b %RESOURCE_RESULT%
)

rem Run GCC from its own bin directory so cc1plus loads the matching UCRT64 DLLs.
pushd "%UCRT64_BIN%"
if errorlevel 1 (
    echo [ERROR] Could not enter the UCRT64 bin directory.
    del /q "%PROJECT_DIR%app_icon_resource.o" 2>nul
    pause
    exit /b 1
)

echo.
echo [INFO] Using compiler:
"%GXX%" --version
if errorlevel 1 (
    popd
    del /q "%PROJECT_DIR%app_icon_resource.o" 2>nul
    echo.
    echo [ERROR] GCC could not start. The UCRT64 installation may be damaged or mismatched.
    pause
    exit /b 1
)

echo.
echo [INFO] Building PersianTaskManager.exe ...
"%GXX%" -std=c++11 -O2 -Wall -Wextra ^
    -finput-charset=UTF-8 -fexec-charset=UTF-8 -mwindows ^
    "%PROJECT_DIR%TaskManager.cpp" ^
    "%PROJECT_DIR%app_icon_resource.o" ^
    -o "%PROJECT_DIR%PersianTaskManager.exe" ^
    -lcomctl32 -lshell32 -ladvapi32 -luser32 -lgdi32

set "BUILD_RESULT=%ERRORLEVEL%"
popd

del /q "%PROJECT_DIR%app_icon_resource.o" 2>nul

if not "%BUILD_RESULT%"=="0" (
    echo.
    echo [ERROR] Build failed. See the compiler messages above.
    pause
    exit /b %BUILD_RESULT%
)

echo.
echo [SUCCESS] Build completed:
echo %PROJECT_DIR%PersianTaskManager.exe
echo [SUCCESS] icon.ico is embedded in the EXE and is also used by System Tray.
echo.
pause
exit /b 0
