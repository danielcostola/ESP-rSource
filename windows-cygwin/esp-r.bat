@echo off
rem ESP-r from a command prompt or a script, in the current folder. Text mode shows its output here:
rem   esp-r.bat bps -file model.cfg -mode text      With no options, it opens ESP-r (as ESP-r.exe).
setlocal
if "%~1"=="" (start "" "%~dp0ESP-r.exe" & exit /b 0)
set CYGWIN=nodosfilewarning
"%~dp0cygwin\bin\bash.exe" /etc/esp-r/start.sh --here %*
