# ESP-r for Windows (X11 edition): safety of the installation

For system administrators who install ESP-r on shared or managed computers, for example across a university campus or a company. ESP-r is a program for building simulation written for Linux; on Windows it runs with a small copy of Cygwin that comes inside the installer.

## In short

- One installation per computer, in `C:\Program Files\ESP-r_X11`. ESP-r and its Cygwin are both in that folder, about 650 MB in total.
- Only administrators can change it. Users can read and run it. They do not need administrator rights to use ESP-r.
- Each user's models, settings and temporary files are in their own Windows profile.
- It adds no services, scheduled tasks, drivers or programs that start with Windows, and does not change the PATH.
- Uninstalling removes ESP-r and its Cygwin. The users' models and settings stay.

## Installing on many computers

| Task | Command (as administrator or SYSTEM) |
|---|---|
| Install or upgrade | `ESP-r_X11-<version>-setup.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /LOG="C:\Windows\Temp\esp-r.log"` |
| Uninstall | `"C:\Program Files\ESP-r_X11\unins000.exe" /VERYSILENT /SUPPRESSMSGBOXES /NORESTART` |
| Check an installed copy | `test_security.ps1` (in `windows-cygwin` of the source code; with no options it only reads) |

Exit code 0 means success; with any other code, the log gives the reason. Setup downloads nothing. An upgrade closes ESP-r if it is open, so run it when nobody is working.

**Check the file first.** The installer does not have a digital signature yet. Compare `Get-FileHash ESP-r_X11-<version>-setup.exe` with the SHA256 published with the release, and keep the installer in a folder that users cannot write to.

## How it is protected

| Risk | Measure |
|---|---|
| A user changes a program that others run | Before copying any file, setup creates a new folder and sets its permissions: full control for SYSTEM and Administrators, read and execute for Users, nothing inherited. It uses security identifiers (SIDs), so the language of Windows does not matter. |
| A user prepares the folder before the installation | Setup stops if the folder already has files that are not from an installed ESP-r. It also refuses any place outside Program Files. |
| An upgrade keeps files that were changed | The earlier version is removed first; the new one goes into a new folder. |
| Programs or settings loaded from shared places | `/tmp` is the temporary folder of each user. The other Cygwin folders are read-only. ESP-r starts with a PATH that has only its own folders and those of Windows. |
| One user reads or changes the models of another | Models go to the folder `ESP-r` of the user's Windows profile, which Windows closes to other ordinary users. |
| One user sees or controls the ESP-r windows of another | Each session has its own display server (X server). It does not listen on the network, and only its user can open the file needed to connect to it. |
| The Cygwin terminal | It runs with the rights of the user, like the Windows command prompt. It gives no additional access. |

## Known limits

- **Smart App Control.** ESP-r and Cygwin are not digitally signed, and this function of Windows 11 blocks unsigned programs that Microsoft does not know ("Bad Image", error 0xc0e90002). ESP-r then installs but does not start. See its state in Windows Security > App & browser control. Other rules that only allow signed programs (App Control for Business, AppLocker) need an exception for the ESP-r folder, which users cannot change.
- **Shared memory of Cygwin.** While a Cygwin program runs, Cygwin keeps a small area of memory that other users of the same computer can open. If two users have sessions open at the same time (Remote Desktop servers, "Switch user"), a malicious one might disturb the ESP-r of the other. ESP-r stops all its programs when its last window is closed, and logging off also stops them. Windows then deletes this memory. With one user at a time, nothing is left for the next one.
- **Network.** When it starts, ESP-r asks `www.esru.strath.ac.uk` for the notes of the current version. It works without a connection.
- **Administrators** can read all files, as with any Windows program.
- **Security updates of Cygwin** come with new versions of ESP-r. The versions included are listed in `cygwin\etc\cygwin-packages.txt`.
- **Private installation.** The option `/CURRENTUSER` installs a copy for one user, without administrator rights. That user can change its files, so do not use it for a shared installation.

## How it is tested

`test_installer.ps1` runs on a blank Windows. It installs ESP-r silently and runs the ESP-r test suite with ordinary accounts. Then two ordinary accounts try to change the installation, read each other's files and capture each other's windows; every attempt must fail. Last, it upgrades and uninstalls ESP-r and checks what is left.
