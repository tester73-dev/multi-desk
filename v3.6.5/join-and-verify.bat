@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
echo === Multi Desk v3.6.5 Join & Verify ===
echo.

call :join "MultiDesk-Setup-3.6.5.exe" 138873791 "53a1d8f11c3d797fe7b25c076869fd7aa5591efcb798d6b9cf7ecbc44ca41a57"
call :join "MultiDesk-FullKVM-Setup-3.6.5.exe" 139303837 "0de780f0949956fe78252fa074b0951eb2ca9a839e84c7f3814bf955308cd211"
call :join "MultiDesk-Portable-3.6.5.exe" 122321060 "012ca963df8092427903ab00c6ab05d01ac15dee1b9984fa5ec535ed78b4423b"
call :join "MultiDesk-Offline-Source.zip" 140605714 "9714fd4aeb2b88b68178f530e77afadb6056715989b1772196df1edc5fd6dc43"

echo.
call :verify "MultiDesk-v3.6.5-standard.apk" "f0496c20ff9ea3a6bb7c2927a9d4b83ede92f1e97192afb8c0e0f98d5390305a"
call :verify "MultiDesk-v3.6.5-full.apk" "e1dce237934037887e4fdd5b0802595f54b8b5f2079be20c7c418eaeb41e08c1"
echo.
pause
exit /b 0

:join
set "NAME=%~1"
set "EXPECT_SIZE=%~2"
set "EXPECT_HASH=%~3"
if not exist "%NAME%.00" exit /b 0
if not exist "%NAME%.01" (
  echo [MISSING] %NAME%.01 not found!
  exit /b 0
)
copy /b "%NAME%.00"+"%NAME%.01" "%NAME%" >nul
for %%I in ("%NAME%") do set "SZ=%%~zI"
echo [MERGED] %NAME% ^(!SZ! bytes, expected %EXPECT_SIZE%^)
call :verify "%NAME%" "%EXPECT_HASH%"
exit /b 0

:verify
set "NAME=%~1"
set "EXPECT_HASH=%~2"
if not exist "%NAME%" exit /b 0
set "GOT="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "%NAME%" SHA256') do (
  if not defined GOT set "GOT=%%H"
)
set "GOT=!GOT: =!"
if /i "!GOT!"=="%EXPECT_HASH%" (
  echo [OK] SHA-256 MATCH: %NAME%
) else (
  echo [FAIL] SHA-256 MISMATCH: %NAME%
  echo   Got:      !GOT!
  echo   Expected: %EXPECT_HASH%
  echo   Please re-download the .00 and .01 parts for %NAME%.
)
exit /b 0
