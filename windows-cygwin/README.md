# ESP-r Windows installer, Cygwin build (no WSL)

This folder is the Cygwin/X11 route. It is separate from the native Windows
port (MinGW + GTK) found elsewhere in the source tree.

ESP-r runs on Windows as a Cygwin X11 build. Instead of a full Cygwin
installation, the installer carries a minimal Cygwin root with only what ESP-r
needs: cygwin1.dll and the DLLs of the ESP-r modules, `sh`/`bash`/`tcsh` and
the few tools ESP-r calls (mkdir, rm, cp, mv, chmod, ls, gzip, tar), the X
server (XWin, multi-window mode) and its fonts.

- `make_bundle.sh` (run in Cygwin after `./Install --silent -d /opt/esp-r`)
  writes the bundle folder; DLLs are found with `cygcheck`.
- `esp-r.bat` starts XWin once and then an ESP-r module (default prj):
  `esp-r.bat`, `esp-r.bat bps -file model.cfg -mode text`.
- `esp-r.iss` (Inno Setup) turns the bundle into `esp-r-<version>-setup.exe`
  with Start-menu (and optional desktop) shortcuts and an uninstaller.

The CircleCI job `windows-installer` (pull requests homologation ->
pre-release-win) installs Cygwin on a Windows runner, builds ESP-r, makes the
bundle, runs a text-mode smoke test and builds the installer (attached to a
GitHub pre-release of its own when the job passes).
