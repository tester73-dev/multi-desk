@echo off
setlocal
cd /d "%~dp0"
echo Joining Multi Desk v3.6.5 split files...
if exist "MultiDesk-Setup-3.6.5.exe.00" if exist "MultiDesk-Setup-3.6.5.exe.01" (
  copy /b "MultiDesk-Setup-3.6.5.exe.00"+"MultiDesk-Setup-3.6.5.exe.01" "MultiDesk-Setup-3.6.5.exe" >nul
  echo [OK] MultiDesk-Setup-3.6.5.exe
)
if exist "MultiDesk-FullKVM-Setup-3.6.5.exe.00" if exist "MultiDesk-FullKVM-Setup-3.6.5.exe.01" (
  copy /b "MultiDesk-FullKVM-Setup-3.6.5.exe.00"+"MultiDesk-FullKVM-Setup-3.6.5.exe.01" "MultiDesk-FullKVM-Setup-3.6.5.exe" >nul
  echo [OK] MultiDesk-FullKVM-Setup-3.6.5.exe
)
if exist "MultiDesk-Portable-3.6.5.exe.00" if exist "MultiDesk-Portable-3.6.5.exe.01" (
  copy /b "MultiDesk-Portable-3.6.5.exe.00"+"MultiDesk-Portable-3.6.5.exe.01" "MultiDesk-Portable-3.6.5.exe" >nul
  echo [OK] MultiDesk-Portable-3.6.5.exe
)
if exist "MultiDesk-Offline-Source.zip.00" if exist "MultiDesk-Offline-Source.zip.01" (
  copy /b "MultiDesk-Offline-Source.zip.00"+"MultiDesk-Offline-Source.zip.01" "MultiDesk-Offline-Source.zip" >nul
  echo [OK] MultiDesk-Offline-Source.zip
)
echo.
echo SHA-256 Checksums (compare with SHA256SUMS.txt):
for %%F in (MultiDesk-Setup-3.6.5.exe MultiDesk-FullKVM-Setup-3.6.5.exe MultiDesk-Portable-3.6.5.exe MultiDesk-v3.6.5-standard.apk MultiDesk-v3.6.5-full.apk MultiDesk-Offline-Source.zip) do (
  if exist "%%F" (
    echo --- %%F ---
    certutil -hashfile "%%F" SHA256 | findstr /v "hash CertUtil"
  )
)
echo.
pause
