@echo off
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

set "LOG_FILE=UvMaker.log"
echo ======================================== > "%LOG_FILE%"
echo UvMaker run started: %date% %time% >> "%LOG_FILE%"
echo Working directory: %SCRIPT_DIR% >> "%LOG_FILE%"
echo ======================================== >> "%LOG_FILE%"

set "CONFIG_FILE=config.txt"
if not exist "%CONFIG_FILE%" (
  echo Error: %CONFIG_FILE% was not found in %SCRIPT_DIR%
  echo Error: %CONFIG_FILE% was not found in %SCRIPT_DIR% >> "%LOG_FILE%"
  echo See log: %SCRIPT_DIR%%LOG_FILE%
  pause
  exit /b 1
)

:: Read config.txt line by line into variables
set /a count=1
for /f "usebackq delims=" %%x in ("%CONFIG_FILE%") do (
    set "video!count!=%%x"
    set /a count+=1
)

if "%video1%"=="" (
  echo Error: Missing line 1 in %CONFIG_FILE%
  echo Error: Missing line 1 in %CONFIG_FILE% >> "%LOG_FILE%"
  echo See log: %SCRIPT_DIR%%LOG_FILE%
  pause
  exit /b 1
)
if "%video2%"=="" (
  echo Error: Missing line 2 in %CONFIG_FILE%
  echo Error: Missing line 2 in %CONFIG_FILE% >> "%LOG_FILE%"
  echo See log: %SCRIPT_DIR%%LOG_FILE%
  pause
  exit /b 1
)
if "%video3%"=="" (
  echo Error: Missing line 3 in %CONFIG_FILE%
  echo Error: Missing line 3 in %CONFIG_FILE% >> "%LOG_FILE%"
  echo See log: %SCRIPT_DIR%%LOG_FILE%
  pause
  exit /b 1
)
if "%video4%"=="" (
  echo Error: Missing line 4 in %CONFIG_FILE%
  echo Error: Missing line 4 in %CONFIG_FILE% >> "%LOG_FILE%"
  echo See log: %SCRIPT_DIR%%LOG_FILE%
  pause
  exit /b 1
)

for %%F in ("%video1%" "%video2%" "%video3%" "%video4%") do (
  if not exist "%%~fF" (
    echo Error: Input file not found: %%~fF
    echo Error: Input file not found: %%~fF >> "%LOG_FILE%"
    echo See log: %SCRIPT_DIR%%LOG_FILE%
    pause
    exit /b 1
  )

  echo [ffprobe] Checking: %%~fF >> "%LOG_FILE%"
  ffprobe -v error -select_streams v:0 -show_entries stream=codec_type -of csv=p=0 "%%~fF" >> "%LOG_FILE%" 2>&1
  if errorlevel 1 (
    echo Error: Input has no readable video packets: %%~fF
    echo Re-create the slices first, then run this script again.
    echo Error: Input has no readable video packets: %%~fF >> "%LOG_FILE%"
    echo See log: %SCRIPT_DIR%%LOG_FILE%
    pause
    exit /b 1
  )
)

:: Assemble the 4K mosaic map from left to right, top to bottom
:: Column 1: Video A (0,0) -> Size: 1280x2160
:: Column 2: Video B (1280,0) -> Size: 1280x1800 (Leaves 1280x360 dead zone at Y=1800)
:: Column 3: Video C (2560,0) -> Size: 1280x1080
:: Column 3: Video D (2560,1080) -> Size: 1280x1080

ffmpeg -y ^
  -i "!video1!" ^
  -i "!video2!" ^
  -i "!video3!" ^
  -i "!video4!" ^
  -filter_complex "color=c=black:s=3840x2160:r=30[base];[base][0:v]overlay=0:0:shortest=1[step1];[step1][1:v]overlay=1280:0:shortest=1[step2];[step2][2:v]overlay=2560:0:shortest=1[step3];[step3][3:v]overlay=2560:1080:shortest=1,format=yuv420p[vout]" ^
  -map "[vout]" -an -c:v libx264 -preset ultrafast -crf 23 -threads 1 -x264-params "ref=1:rc-lookahead=10" -movflags +faststart -shortest final_mosaic_new_specs.mp4 >> "%LOG_FILE%" 2>&1

set "FFMPEG_EXIT=%ERRORLEVEL%"
echo ffmpeg exit code: %FFMPEG_EXIT% >> "%LOG_FILE%"

if not "%FFMPEG_EXIT%"=="0" (
    echo Error: ffmpeg failed while creating final_mosaic_new_specs.mp4
    echo Error: ffmpeg failed while creating final_mosaic_new_specs.mp4 >> "%LOG_FILE%"
    echo ffmpeg exit code: %FFMPEG_EXIT%
    echo See log: %SCRIPT_DIR%%LOG_FILE%
    pause
    exit /b 1
)

echo Mosaic complete: final_mosaic_new_specs.mp4
echo Mosaic complete: final_mosaic_new_specs.mp4 >> "%LOG_FILE%"
echo Log saved to: %SCRIPT_DIR%%LOG_FILE%

pause