# ESP-r for Windows (X11 edition): installer

This folder makes the X11 edition, which uses Cygwin (no WSL). The native Windows
port (MinGW + GTK), found elsewhere in the source tree, is the GTK edition. The names,
folders and entries in the list of apps differ, so that both can be installed.

ESP-r runs on Windows as a Cygwin X11 build. Instead of a full Cygwin
installation, the installer carries a minimal Cygwin root with only what ESP-r
needs: cygwin1.dll and the DLLs of the ESP-r modules, `sh`/`bash`/`tcsh` and
the few tools ESP-r calls, a terminal, the X server (XWin, multi-window mode)
and its fonts. Everything goes to `C:\Program Files\ESP-r_X11`.

## Build and test, with no questions

Clone with `git -c core.autocrlf=false clone ...`, to a path without spaces.

- On your computer, in two blank Windows Sandboxes (the computer itself is not
  changed): `powershell -ExecutionPolicy Bypass -File windows-cygwin\sandbox.ps1`
- On a throwaway machine, such as a CI runner, as administrator:
  `build_installer.ps1`, then `test_installer.ps1 -Setup <file> -Throwaway`.

Both end with exit code 0 only if all is well. `build_installer.ps1 -Steps` and
`test_installer.ps1 -Parts` or `-Groups` repeat one part after a failure.

## Digital signature

Windows 11 with Smart App Control only runs programs that it knows or that are
signed, and it checks every `.exe` and `.dll`. Give the command that signs one file
(`$f`); it needs a certificate from an authority that Windows trusts:

    build_installer.ps1 -SignCommand 'signtool sign /a /fd sha256 /tr <time server> /td sha256 $f'

It signs `ESP-r.exe`, the ESP-r modules, the uninstaller and the installer. The files
of Cygwin, which are not made here, are only signed with `-SignCygwin`: some
certificates do not allow it (SignPath Foundation), and who signs answers for them.
Without a command nothing is signed. In a CI job, put the command in the variable
`ESPR_SIGN_COMMAND`, and any password in a secret of the job, never in this repository.
`test_installer.ps1` checks the signatures of an installed copy.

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
