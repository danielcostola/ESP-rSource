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

## Package for the Microsoft Store (MSIX)

The same files as in the installer, in the format of the Store. It is made only when asked for,
after the step `bundle`:

    build_installer.ps1 -Steps msix
    test_msix.ps1 -Package output\ESP-r_X11-<version>.msix -Throwaway

- Send the package not signed: the Store signs it. The identity in `build_installer.ps1` and the name in
  `AppxManifest.xml` are the ones that Partner Center gave to ESP-r (Product identity): do not change them.
- The Store takes only numbers as version, and each package sent must have a higher one:
  13.3.19-pre.1 and 13.3.19 are both 13.3.19.0. `-MsixVersion` gives another one
  (four numbers, the last one 0).
- Partner Center asks why ESP-r needs `runFullTrust`: it is an ordinary desktop program that starts
  its modules and an X server, and works on the model files of the user. It never needs an administrator.
- The texts and images of the page in the Store are in `store`: `store\listing.md` says what goes in each field.
- Windows keeps the programs, read-only, in `C:\Program Files\WindowsApps`; models and temporary files
  are where the installer has them. There is no `esp-r.bat` for the command prompt: use the terminal.
- The programs of a package do not look for DLLs in `PATH`: `AppxManifest.xml` names the folder.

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
| `AppxManifest.xml` | the package for the Microsoft Store: names, icons, permissions |
| `store/` | texts and images of the page in the Microsoft Store |
| `test_installer.ps1` | installs, runs `tester/ci_tests.sh` and the checks below, upgrades, uninstalls |
| `test_security.ps1` | checks an installed copy against other users of the computer |
| `test_msix.ps1` | signs a copy of the package for the test, installs it, runs the checks and the test suite, uninstalls it |
| `sandbox.ps1` | runs the build and the tests in Windows Sandbox |
| `SECURITY.md` | for system administrators: how the installation is protected |

In CircleCI (pull requests homologation -> pre-release-win), the job
`windows-installer` only builds the installer and attaches it to a GitHub
pre-release of its own. Run the tests on your computer before (`sandbox.ps1`).
