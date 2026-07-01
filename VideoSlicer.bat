@echo off
setlocal enabledelayedexpansion

:: Check if a file was actually dragged and dropped
if "%~1"=="" (
    echo Error: Please drag and drop a video file onto this script.
    pause
    exit /b
)

:: Slicing heights: 2160 + 1080 + 1800 + 1080 = 6120 total height
:: Run each slice as a separate command to avoid multi-output mapping issues.
ffmpeg -y -i "%~1" -vf "crop=1280:2160:0:0" -an output1.mp4
if errorlevel 1 (
    echo Error: Failed while creating output1.mp4
    pause
    exit /b 1
)
ffmpeg -y -i "%~1" -vf "crop=1280:1080:0:2160" -an output3.mp4
if errorlevel 1 (
    echo Error: Failed while creating output3.mp4
    pause
    exit /b 1
)
ffmpeg -y -i "%~1" -vf "crop=1280:1800:0:3240" -an output2.mp4
if errorlevel 1 (
    echo Error: Failed while creating output2.mp4
    pause
    exit /b 1
)
ffmpeg -y -i "%~1" -vf "crop=1280:1080:0:5040" -an output4.mp4
if errorlevel 1 (
    echo Error: Failed while creating output4.mp4
    pause
    exit /b 1
)

echo Slicing complete!
pause