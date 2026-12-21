@echo off
setlocal enabledelayedexpansion

color 0A

echo.
echo ========================================
echo          COMPRESS IMAGES
echo   Compresses JPG, PNG, GIF files
echo   Converts .jpeg to .jpg
echo ========================================
echo.
echo Requirements: ImageMagick (recommended) or .NET runtime, and Node.js
echo.
echo This will:
echo  - Compress all JPEG, PNG, GIF images in subfolders
echo  - Convert .jpeg files to .jpg
echo  - Strip metadata while keeping good quality
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\compress-images.ps1"
if errorlevel 1 goto fail

echo.
echo ========================================
echo        UPDATE GALLERY MANIFEST
echo   Scans folders and generates image listings
echo ========================================
echo.

node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is required to generate the manifest.
    echo Install it from https://nodejs.org and run RUN.bat again.
    pause
    exit /b 1
)

node "%~dp0scripts\generate-manifest.js"
if errorlevel 1 goto fail
goto done

:fail
echo.
echo FAILED! Check the messages above.
echo.
pause
exit /b 1

:done
echo.
echo ========================================
echo       ALL DONE!
echo   Open index.html to view the gallery
echo ========================================
echo.
pause
