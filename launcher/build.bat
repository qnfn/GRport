@echo off
setlocal
rem Usage: build.bat [dest]
rem Builds dist\GRport.exe with PyInstaller and copies it to dest.
rem Default dest: ..\GRport

pushd "%~dp0"
if errorlevel 1 exit /b 1

set "dest=%~1"
if not defined dest set "dest=%~dp0..\GRport"

python tools\make_icons.py
if errorlevel 1 exit /b %errorlevel%

rem Version stamp for the unpacked files (grport\__main__.py: _restart_if_borrowed).
python -c "from grport import __version__; open('assets/version.txt', 'w').write(__version__)"
if errorlevel 1 exit /b %errorlevel%

python -m PyInstaller --noconfirm --onefile --windowed --name GRport --icon assets\grport.ico ^
    --exclude-module numpy --add-data "assets;assets" ^
    --distpath dist --workpath build grport\__main__.py
if errorlevel 1 exit /b %errorlevel%

if not exist "%dest%" mkdir "%dest%"
if errorlevel 1 exit /b %errorlevel%

copy /Y "dist\GRport.exe" "%dest%\GRport.exe"
if errorlevel 1 exit /b %errorlevel%

dir "%dest%\GRport.exe"
popd
