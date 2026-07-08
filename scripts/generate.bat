@echo off
REM Code Generation Script for JAPFA QCSHARP (Windows)
REM Allows selective code generation to save time

setlocal enabledelayedexpansion

REM Check if FVM is being used
set USE_FVM=false
if exist ".fvm\fvm_config.json" set USE_FVM=true
if exist ".fvmrc" set USE_FVM=true

if "%USE_FVM%"=="true" (
    where fvm >nul 2>nul
    if %ERRORLEVEL% EQU 0 (
        set FLUTTER_CMD=fvm flutter
        echo [32m✓ FVM detected and will be used[0m
    ) else (
        set FLUTTER_CMD=flutter
        echo [33m⚠ FVM config found but fvm command not available[0m
        echo   Install FVM or the script will use regular flutter
    )
) else (
    set FLUTTER_CMD=flutter
)

echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║         JAPFA QCSHARP - Code Generation Script          ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

:menu
echo [33mSelect what to generate:[0m
echo.
echo   1) All (Riverpod, Freezed, JSON, Drift, Assets)
echo   2) Riverpod only (*.g.dart for providers)
echo   3) Freezed only (*.freezed.dart for models)
echo   4) JSON Serializable only (*.g.dart for JSON)
echo   5) Drift only (*.drift.dart for database)
echo   6) Assets only (flutter_gen)
echo   7) Riverpod + Freezed + JSON
echo   8) Clean and rebuild all
echo   9) Watch mode (all)
echo   0) Exit
echo.
set /p choice="Enter your choice [1-9, 0]: "

echo.

if "%choice%"=="1" goto all
if "%choice%"=="2" goto riverpod
if "%choice%"=="3" goto freezed
if "%choice%"=="4" goto json
if "%choice%"=="5" goto drift
if "%choice%"=="6" goto assets
if "%choice%"=="7" goto common
if "%choice%"=="8" goto clean
if "%choice%"=="9" goto watch
if "%choice%"=="0" goto exit
goto invalid

:all
echo [32m→ Generating all code...[0m
%FLUTTER_CMD% pub run build_runner build --delete-conflicting-outputs
goto end

:riverpod
echo [32m→ Generating Riverpod code only (*.g.dart)...[0m
echo [33m  This will generate provider files[0m
%FLUTTER_CMD% pub run build_runner build --delete-conflicting-outputs --build-filter="lib/**/providers/*.g.dart"
goto end

:freezed
echo [32m→ Generating Freezed code only (*.freezed.dart)...[0m
echo [33m  This will generate model files[0m
%FLUTTER_CMD% pub run build_runner build --delete-conflicting-outputs --build-filter="lib/**/models/*.freezed.dart"
goto end

:json
echo [32m→ Generating JSON Serializable code only (*.g.dart)...[0m
echo [33m  This will generate JSON serialization files[0m
%FLUTTER_CMD% pub run build_runner build --delete-conflicting-outputs --build-filter="lib/**/models/*.g.dart"
goto end

:drift
echo [32m→ Generating Drift code only (*.drift.dart)...[0m
echo [33m  This will generate database files[0m
%FLUTTER_CMD% pub run build_runner build --delete-conflicting-outputs --build-filter="lib/core/database/**.drift.dart"
goto end

:assets
echo [32m→ Generating Assets only (flutter_gen)...[0m
echo [33m  This will generate asset references[0m
%FLUTTER_CMD% pub run build_runner build --delete-conflicting-outputs --build-filter="lib/gen/assets.gen.dart"
goto end

:common
echo [32m→ Generating Riverpod + Freezed + JSON code...[0m
echo [33m  This will generate providers, models, and JSON files[0m
%FLUTTER_CMD% pub run build_runner build --delete-conflicting-outputs --build-filter="lib/**/*.g.dart" --build-filter="lib/**/*.freezed.dart"
goto end

:clean
echo [32m→ Cleaning and rebuilding all code...[0m
echo [33m  Step 1: Cleaning...[0m
%FLUTTER_CMD% clean
echo [33m  Step 2: Getting dependencies...[0m
%FLUTTER_CMD% pub get
echo [33m  Step 3: Generating all code...[0m
%FLUTTER_CMD% pub run build_runner build --delete-conflicting-outputs
goto end

:watch
echo [32m→ Starting watch mode (all generators)...[0m
echo [33m  Files will be regenerated automatically on save[0m
echo [33m  Press Ctrl+C to stop[0m
echo.
%FLUTTER_CMD% pub run build_runner watch --delete-conflicting-outputs
goto end

:exit
echo [34mExiting...[0m
exit /b 0

:invalid
echo [31mInvalid choice![0m
exit /b 1

:end
echo.
if %ERRORLEVEL% EQU 0 (
    echo [32m✓ Code generation completed successfully![0m
) else (
    echo [31m✗ Code generation failed![0m
    exit /b 1
)
