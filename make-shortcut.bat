@echo off
rem Double-click once to make "Draw to the Sky" shortcuts with the star icon:
rem one on the Desktop and one in this folder. Both start the app (start.bat).
rem Run it again after moving the folder or copying it to another computer,
rem because a shortcut remembers the exact place of the files.
set "DTS_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d = $env:DTS_DIR.TrimEnd('\'); $ws = New-Object -ComObject WScript.Shell; $icon = Join-Path $d 'static\icon.ico'; foreach ($f in @([Environment]::GetFolderPath('Desktop'), $d)) { $l = $ws.CreateShortcut((Join-Path $f 'Draw to the Sky.lnk')); $l.TargetPath = (Join-Path $d 'start.bat'); $l.WorkingDirectory = $d; $l.WindowStyle = 7; $l.Description = 'Start Draw to the Sky'; if (Test-Path $icon) { $l.IconLocation = $icon + ',0' }; $l.Save(); Write-Host ('Made: ' + (Join-Path $f 'Draw to the Sky.lnk')) }; if (-not (Test-Path $icon)) { Write-Host 'No static\icon.ico found, so the shortcuts use the normal icon.' }"
if errorlevel 1 (
  echo.
  echo Something went wrong while making the shortcuts.
)
echo.
pause
