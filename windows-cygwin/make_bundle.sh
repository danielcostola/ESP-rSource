#!/bin/bash
# Build a minimal, self-contained Cygwin root with ESP-r and an X server,
# ready for the Windows installer (esp-r.iss). Run inside Cygwin after
#   ./Install --silent -d /opt/esp-r
# Usage: windows-cygwin/make_bundle.sh [/opt/esp-r] [output folder]
# Layout (cygwin1.dll takes the folder above bin as its root "/"):
#   bin/  (Cygwin also maps /usr/bin to it) cygwin1.dll, the DLLs ESP-r and XWin need, sh/bash, a few tools, XWin
#   opt/esp-r/  the ESP-r installation       etc/, usr/share/  fonts and X data
set -e
ESP=${1:-/opt/esp-r}; OUT=${2:-$PWD/esp-r-win}
[ -x "$ESP/bin/prj.exe" ] || { echo "No ESP-r installation in $ESP"; exit 1; }
rm -rf "$OUT"; mkdir -p "$OUT"/{bin,opt,tmp,etc,usr/share,home}

# ESP-r itself. Links are copied as files (-L): Windows programs, the installer
# included, cannot read Cygwin links.
cp -aL "$ESP" "$OUT/opt/esp-r"

# Tools used by ESP-r (system calls) and its scripts, plus the X server.
TOOLS="sh bash tcsh csh mkdir rm cp mv chmod ls cat gzip gunzip tar sed awk gawk grep date env
       timeout xargs nproc sleep tail dirname basename head which
       XWin xkbcomp xterm magick import convert"
for t in $TOOLS; do
  f=$(command -v "$t" 2>/dev/null) || { echo "warning: $t not found"; continue; }
  cp -aL "$f" "$OUT/bin/"
done

# DLLs: everything the executables above and the ESP-r modules link to.
dlls() { cygcheck "$1" 2>/dev/null | tr -d '\r' | sed 's/^ *//' | grep -i '\.dll$' ; }
for f in "$OUT"/bin/*.exe "$OUT"/opt/esp-r/bin/*.exe; do
  for d in $(dlls "$f"); do
    u=$(cygpath -u "$d")
    case "$u" in /usr/bin/*|/bin/*) cp -n "$u" "$OUT/bin/" ;; esac   # skip Windows system DLLs
  done
done

# ImageMagick (image capture): its settings and file formats.
mkdir -p "$OUT/lib"
cp -aL /usr/lib/ImageMagick* "$OUT/lib/" 2>/dev/null || true
cp -aL /etc/ImageMagick* "$OUT/etc/" 2>/dev/null || true

# X server data and fonts (Xft/fontconfig).
mkdir -p "$OUT/usr/share/X11" "$OUT/usr/share/fonts" "$OUT/etc/fonts"
cp -aL /usr/share/X11/xkb "$OUT/usr/share/X11/" 2>/dev/null || true
cp -aL /usr/share/X11/locale "$OUT/usr/share/X11/" 2>/dev/null || true
cp -aL /etc/fonts/. "$OUT/etc/fonts/"
for d in dejavu TTF misc; do [ -d /usr/share/fonts/$d ] && cp -aL /usr/share/fonts/$d "$OUT/usr/share/fonts/"; done

# Minimal /etc so cygwin1.dll and the shells start quietly.
# /tmp is the temporary folder of the user: the installation folder is read-only for
# users without administrator rights.
printf 'none /cygdrive cygdrive binary,posix=0,user,noacl 0 0\nnone /tmp usertemp binary,posix=0 0 0\n' > "$OUT/etc/fstab"
echo "ESP-r bundle from $(uname -a)" > "$OUT/etc/esp-r-bundle.txt"
cp "$(dirname "$0")/esp-r.bat" "$OUT/"
magick "$(dirname "$0")/../src/bitmaps/hicolor/192x192/apps/esp-r.png" -define icon:auto-resize=192,64,48,32,16 "$OUT/esp-r.ico"
du -sh "$OUT"
