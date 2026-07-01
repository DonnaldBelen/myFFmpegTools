@echo off
setlocal enabledelayedexpansion

:: Check if a file was dragged and dropped
if "%~1"=="" (
    echo Error: Please drag and drop a video file onto this script.
    pause
    exit /b
)

:: Define the input file path
set "INPUT_FILE=%~1"

:: Define the output file path (keeps same folder, appends text)
set "OUTPUT_FILE=%~dpn1_oculus_compatible.mp4"

echo Processing: %~nx1...
echo Optimizing video dimensions and bitrate for Meta Quest 3...
echo.

:: Run the optimized FFmpeg command
ffmpeg -i "%INPUT_FILE%" -vf "scale=1920:1080" -c:v libx264 -profile:v high -level 4.2 -pix_fmt yuv420p -crf 22 -c:a aac -b:a 128k "%OUTPUT_FILE%"

echo.
echo ===================================================
echo Done! Optimized file saved as:
echo "%OUTPUT_FILE%"
echo ===================================================
echo.
pause