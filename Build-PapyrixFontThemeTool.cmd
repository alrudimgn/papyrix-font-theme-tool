@echo off
setlocal
cd /d "%~dp0"
python -m PyInstaller --noconfirm --clean --onedir --windowed --name PapyrixFontThemeToolPortable --specpath ".\build" --contents-directory _internal --hidden-import freetype --hidden-import freetype.raw --add-data "%CD%\fontconvert.py;." .\papyrix_font_theme_gui.py
if errorlevel 1 exit /b %errorlevel%
if exist ".\dist\PapyrixFontThemeToolPortable" copy /Y ".\fontconvert.py" ".\dist\PapyrixFontThemeToolPortable\fontconvert.py" >nul
if exist ".\dist\PapyrixFontThemeToolPortable" copy /Y ".\README_PORTABLE.md" ".\dist\PapyrixFontThemeToolPortable\README.md" >nul
if exist ".\dist\PapyrixFontThemeToolPortable.zip" del /q ".\dist\PapyrixFontThemeToolPortable.zip"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Compress-Archive -Path '.\dist\PapyrixFontThemeToolPortable\*' -DestinationPath '.\dist\PapyrixFontThemeToolPortable.zip' -Force"
if exist ".\build\PapyrixFontThemeToolPortable" rmdir /s /q ".\build\PapyrixFontThemeToolPortable"
echo Portable ready:
echo   Folder: %CD%\dist\PapyrixFontThemeToolPortable
echo   Zip:    %CD%\dist\PapyrixFontThemeToolPortable.zip
