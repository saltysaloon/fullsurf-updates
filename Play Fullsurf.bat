@echo off
cd /d "%~dp0"
if exist Fullsurf.exe goto play
if not exist Fullsurf-launcher.zip goto unpack
echo Getting Fullsurf ready...
tar -xf Fullsurf-launcher.zip
if not exist Fullsurf.exe powershell -NoProfile -Command "Expand-Archive -LiteralPath Fullsurf-launcher.zip -DestinationPath . -Force"
if not exist Fullsurf.exe goto unpack
:play
start "" "Fullsurf.exe"
exit /b
:unpack
echo Right-click the zip you downloaded, choose Extract All, and start this again from the new folder.
pause
