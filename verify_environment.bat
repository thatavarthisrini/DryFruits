@echo off
REM DryFruit Marketplace - Environment Verification Script (Windows)
REM This script checks that all development requirements are installed

echo.
echo ==========================================
echo DryFruit Marketplace - Environment Check
echo ==========================================
echo.

setlocal enabledelayedexpansion

set PASSED=0
set FAILED=0

REM Check Flutter
echo Checking Flutter SDK...
where flutter >nul 2>nul
if %errorlevel% equ 0 (
    for /f "tokens=*" %%i in ('flutter --version') do set FLUTTER_VER=%%i
    echo [OK] Flutter: !FLUTTER_VER!
    set /a PASSED+=1
) else (
    echo [FAIL] Flutter: NOT FOUND
    set /a FAILED+=1
)
echo.

REM Check Dart
echo Checking Dart SDK...
where dart >nul 2>nul
if %errorlevel% equ 0 (
    for /f "tokens=*" %%i in ('dart --version') do set DART_VER=%%i
    echo [OK] Dart: !DART_VER!
    set /a PASSED+=1
) else (
    echo [FAIL] Dart: NOT FOUND
    set /a FAILED+=1
)
echo.

REM Check Git
echo Checking Git...
where git >nul 2>nul
if %errorlevel% equ 0 (
    for /f "tokens=*" %%i in ('git --version') do set GIT_VER=%%i
    echo [OK] Git: !GIT_VER!
    set /a PASSED+=1
) else (
    echo [FAIL] Git: NOT FOUND
    set /a FAILED+=1
)
echo.

REM Check Android SDK
echo Checking Android SDK...
if defined ANDROID_HOME (
    echo [OK] Android SDK: %ANDROID_HOME%
    set /a PASSED+=1
) else (
    echo [WARN] Android SDK: ANDROID_HOME not set
    set /a FAILED+=1
)
echo.

REM Run Flutter Doctor
echo Running Flutter Doctor...
echo.
call flutter doctor

echo.
echo ==========================================
echo Summary
echo ==========================================
echo Passed: %PASSED%
echo Failed: %FAILED%
echo.

if %FAILED% equ 0 (
    echo All checks passed! Your environment is ready.
    exit /b 0
) else (
    echo Some checks failed. See above for details.
    exit /b 1
)
