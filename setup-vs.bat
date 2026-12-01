@echo off
rem --------------------------------------------------------------------------
rem WornVinyl - configure a Windows build (the counterpart of setup-xcode.sh)
rem
rem   setup-vs.bat               configure into build\ with the newest Visual Studio
rem   setup-vs.bat --open        ...and open the solution
rem   setup-vs.bat -DXYZ=...     extra arguments go to cmake
rem
rem Then build:   cmake --build build --config Release
rem Plug-in:      build\VST3\Release\WornVinyl.vst3   (a FOLDER - copy all of it
rem               to C:\Program Files\Common Files\VST3)
rem Tests:        ctest --test-dir build -C Release --output-on-failure
rem
rem No -G: CMake picks the newest Visual Studio installed, so this works with
rem VS 2022 and later alike. The first configure clones the VST3 SDK into
rem external\vst3sdk (a few minutes).
rem --------------------------------------------------------------------------
setlocal
cd /d "%~dp0"

set OPEN=0
set ARGS=
:args
if "%~1"=="" goto run
if /i "%~1"=="--open" (set OPEN=1) else (set ARGS=%ARGS% %1)
shift
goto args

:run
cmake -S . -B build -A x64 %ARGS%
if errorlevel 1 exit /b 1
if "%OPEN%"=="1" cmake --open build
endlocal
