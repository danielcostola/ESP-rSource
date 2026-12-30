# ESP-r Windows installer, Cygwin build (no WSL)

This folder is the Cygwin/X11 route. It is separate from the native Windows
port (MinGW + GTK) found elsewhere in the source tree.

ESP-r runs on Windows as a Cygwin X11 build. Instead of a full Cygwin
installation, the installer carries a minimal Cygwin root with only what ESP-r
needs: cygwin1.dll and the DLLs of the ESP-r modules, `sh`/`bash`/`tcsh` and
the few tools ESP-r calls, a terminal, the X server (XWin, multi-window mode)
and its fonts. Everything goes to `C:\Program Files\ESP-r`.

## Build and test, with no questions

Clone with `git -c core.autocrlf=false clone ...`, to a path without spaces.

- On your computer, in two blank Windows Sandboxes (the computer itself is not
  changed): `powershell -ExecutionPolicy Bypass -File windows-cygwin\sandbox.ps1`
- On a throwaway machine, such as a CI runner, as administrator:
  `build_installer.ps1`, then `test_installer.ps1 -Setup <file> -Throwaway`.

Both end with exit code 0 only if all is well. `build_installer.ps1 -Steps` and
`test_installer.ps1 -Parts` or `-Groups` repeat one part after a failure.

## Files

| File | What it does |
|---|---|
| `build_installer.ps1` | installs Cygwin and Inno Setup, compiles ESP-r, makes the installer |
| `make_bundle.sh` | (in Cygwin) copies ESP-r, the tools and their DLLs (found with `cygcheck`) |
| `launcher.cs` | `ESP-r.exe`: starts and stops the X server of the user, and ESP-r or the terminal |
| `start.sh` | environment of the user: home folder, PATH, folder of the models |
| `curl.sh` | lets ESP-r use the curl of Windows |
| `esp-r.bat` | text mode from a command prompt: `esp-r.bat bps -file model.cfg -mode text` |
| `esp-r.iss` | Inno Setup script: permissions, Start menu, upgrade, uninstall |
| `test_installer.ps1` | installs, runs `tester/ci_tests.sh` and the checks below, upgrades, uninstalls |
| `test_security.ps1` | checks an installed copy against other users of the computer |
| `sandbox.ps1` | runs the build and the tests in Windows Sandbox |
| `SECURITY.md` | for system administrators: how the installation is protected |

In CircleCI (pull requests homologation -> pre-release-win), the job
`windows-installer` builds the installer and the job `windows-tests` tests it on
a new machine. It is attached to a GitHub pre-release of its own when both pass.
