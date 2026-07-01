@echo off
setlocal enabledelayedexpansion

:: Check if a file was dragged and dropped
if "%~1"=="" (
    echo Error: Please drag and drop a video file onto this script.
    pause
    exit /b
)

:: Define the output log file name based on the input video name
set "OUTPUT_LOG=%~dpn1_report.txt"

echo Generating report for: %~nx1...
echo =================================================== > "%OUTPUT_LOG%"
echo               VIDEO FILE REPORT LOG                >> "%OUTPUT_LOG%"
echo =================================================== >> "%OUTPUT_LOG%"
echo. >> "%OUTPUT_LOG%"

:: 1. General File Metadata
echo [GENERAL FILE INFO] >> "%OUTPUT_LOG%"
echo File Name:         %~nx1 >> "%OUTPUT_LOG%"
echo File Path:         %~f1 >> "%OUTPUT_LOG%"
echo File Size:         %~z1 bytes >> "%OUTPUT_LOG%"
echo. >> "%OUTPUT_LOG%"

:: 2. Detailed Technical Stream Metadata via FFprobe
echo [TECHNICAL METADATA] >> "%OUTPUT_LOG%"
ffprobe -v error -show_format -show_streams -print_format ini "%~1" >> "%OUTPUT_LOG%" 2>&1

echo =================================================== >> "%OUTPUT_LOG%"
echo Report generated successfully at:
echo "%OUTPUT_LOG%"
echo.
pause