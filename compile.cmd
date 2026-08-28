@echo off
setlocal

set "MCU=%1"
if not defined MCU set "MCU=atmega162"

if "%MCU%"=="atmega162" goto build
if "%MCU%"=="atmega2561" goto build

echo Usage: compile.cmd [atmega162^|atmega2561]
echo   atmega162  - original x0xb0x CPU ^(default^)
echo   atmega2561 - x0xlarge
exit /b 1

:build
cd /d "%~dp0"

make clean
if errorlevel 1 exit /b 1

make MCU=%MCU%
