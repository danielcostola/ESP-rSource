@echo off
rem ESP-r for Windows: starts the bundled X server (once) and an ESP-r module.
rem Usage: esp-r.bat [module] [options]   e.g. esp-r.bat   or   esp-r.bat bps -file model.cfg
setlocal
set "ROOT=%~dp0"
set "PATH=%ROOT%opt\esp-r\bin;%ROOT%bin;%PATH%"
set DISPLAY=:0
set "HOME=%USERPROFILE%"
set CYGWIN=nodosfilewarning
tasklist /FI "IMAGENAME eq XWin.exe" 2>nul | find /I "XWin.exe" >nul
if errorlevel 1 (
  start "" /B "%ROOT%bin\XWin.exe" :0 -multiwindow -nolisten tcp -noclipboardprimary -silent-dup-error -logfile "%TEMP%\esp-r-xwin.log"
  "%SystemRoot%\System32\timeout.exe" /t 2 /nobreak >nul
)
set "MOD=%~1"
if "%MOD%"=="" set MOD=prj
if exist "%ROOT%opt\esp-r\bin\%MOD%.exe" ( shift ) else ( set MOD=prj )
cd /d "%USERPROFILE%"
"%ROOT%opt\esp-r\bin\%MOD%.exe" %1 %2 %3 %4 %5 %6 %7 %8 %9
endlocal
