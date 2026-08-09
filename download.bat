@echo off
set "URL=https://github.com/cloudflare/cloudflared/releases/download/2026.7.3/cloudflared-amd64.pkg"
set "DEST=D:\Download\cloudflared-amd64.pkg"

if not exist "D:\Download" mkdir "D:\Download"

echo Downloading...
curl.exe -fL "%URL%" -o "%DEST%"

if errorlevel 1 (
    echo.
    echo Download gagal.
    pause
    exit /b 1
)

echo.
echo Download berhasil:
echo %DEST%
pause
