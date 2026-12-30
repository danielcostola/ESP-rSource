#!/bin/bash
# Build a minimal, self-contained Cygwin root with ESP-r and an X server,
# ready for the Windows installer (esp-r.iss). Run inside Cygwin after
#   ./Install --silent -d /opt/esp-r
# Usage: windows-cygwin/make_bundle.sh [/opt/esp-r] [output folder]
# Layout:
#   esp-r.bat, esp-r.ico, texts   (build_installer.ps1 adds the launcher ESP-r.exe)
#   cygwin/   cygwin1.dll takes the folder above its bin as its root "/":
#     bin/  (Cygwin also maps /usr/bin to it) cygwin1.dll, the DLLs ESP-r and XWin need, sh/bash, a few tools, XWin
#     opt/esp-r/  the ESP-r installation       etc/, usr/share/  settings, fonts and X data
set -e
ESP=${1:-/opt/esp-r}; TOP=${2:-$PWD/esp-r-win}; OUT=$TOP/cygwin; HERE=$(cd "$(dirname "$0")" && pwd)
[ -x "$ESP/bin/prj.exe" ] || { echo "No ESP-r installation in $ESP"; exit 1; }
rm -rf "$TOP"; mkdir -p "$OUT"/{bin,opt,tmp,etc/esp-r,usr/share,home}

# ESP-r itself. Links are copied as files (-L): Windows programs, the installer
# included, cannot read Cygwin links.
cp -aL "$ESP" "$OUT/opt/esp-r"

# Tools used by ESP-r (system calls), its scripts and tests, the terminal and the X server.
TOOLS="sh bash tcsh csh mkdir rmdir rm cp mv chmod ls cat gzip gunzip tar sed awk gawk grep date env
       timeout xargs nproc sleep tail dirname basename head which find sort uniq cut tr tee wc touch
       diff cmp mktemp realpath id whoami uname hostname ps kill less clear stty tty cygpath mount cygwin-console-helper
       XWin xkbcomp xterm mintty magick import convert"
for t in $TOOLS; do
  f=$(type -P "$t") || { echo "error: $t not found"; exit 1; }
  case "$f" in /usr/bin/*|/bin/*) cp -aL "$f" "$OUT/bin/" ;; *) echo "error: $t is not of Cygwin: $f"; exit 1 ;; esac
done

# DLLs: everything the executables above and the ESP-r modules link to.
dlls() { cygcheck "$1" 2>/dev/null | tr -d '\r' | sed 's/^ *//' | grep -i '\.dll$' ; }
for f in "$OUT"/bin/*.exe "$OUT"/opt/esp-r/bin/*.exe; do dlls "$f"; done | sort -u | while read -r d; do
  u=$(cygpath -u "$d")
  case "$u" in /usr/bin/*|/bin/*) cp -n "$u" "$OUT/bin/" ;; esac   # skip Windows system DLLs
done

# ImageMagick (image capture): its settings and file formats.
mkdir -p "$OUT/lib"
cp -aL /usr/lib/ImageMagick* "$OUT/lib/" 2>/dev/null || true
cp -aL /etc/ImageMagick* "$OUT/etc/" 2>/dev/null || true

# X server data and fonts (Xft/fontconfig); terminal descriptions.
mkdir -p "$OUT/usr/share/X11" "$OUT/usr/share/fonts" "$OUT/etc/fonts"
cp -aL /usr/share/X11/xkb "$OUT/usr/share/X11/" 2>/dev/null || true
cp -aL /usr/share/X11/locale "$OUT/usr/share/X11/" 2>/dev/null || true
cp -aL /etc/fonts/. "$OUT/etc/fonts/"
for d in dejavu TTF misc; do [ -d /usr/share/fonts/$d ] && cp -aL /usr/share/fonts/$d "$OUT/usr/share/fonts/"; done
for t in xterm xterm-256color cygwin dumb; do
  d=usr/share/terminfo/$(printf %x "'$t"); mkdir -p "$OUT/$d"; cp -aL "/$d/$t" "$OUT/$d/" 2>/dev/null || true
done

# Settings of Cygwin. The installation folder is read-only for users, so everything that is
# written is in the Windows profile of the user:
# /tmp is their temporary folder; noacl: new files get the permissions of that folder (without
# it Cygwin gives its own, and the socket of the X server was open to everyone);
# the home folder is the Windows profile (nsswitch.conf; start.sh gives it a name with no spaces).
printf 'none /cygdrive cygdrive binary,posix=0,user,noacl 0 0\nnone /tmp usertemp binary,posix=0,noacl 0 0\n' > "$OUT/etc/fstab"
printf 'passwd: files db\ngroup: files db\ndb_home: windows\ndb_shell: /bin/bash\n' > "$OUT/etc/nsswitch.conf"
cp "$HERE/start.sh" "$OUT/etc/esp-r/"
cp "$HERE/curl.sh" "$OUT/bin/curl"; chmod +x "$OUT"/bin/curl "$OUT"/etc/esp-r/start.sh
cat > "$OUT/etc/bash.bashrc" <<'EOF'
PS1='\[\e[34m\]ESP-r \w\[\e[0m\] \$ '
alias ls='ls --color=auto'
EOF
echo "ESP-r bundle from $(uname -a)" > "$OUT/etc/esp-r-bundle.txt"
cygcheck -c -d > "$OUT/etc/cygwin-packages.txt"      # versions, to look up security notices

cp "$HERE/esp-r.bat" "$TOP/"
cp "$HERE/../src/GPL.txt" "$TOP/License.txt"
cp "$HERE/SECURITY.md" "$TOP/Security.txt"
magick "$HERE/../src/bitmaps/hicolor/192x192/apps/esp-r.png" -define icon:auto-resize=192,64,48,32,16 "$TOP/esp-r.ico"
cp "$TOP/esp-r.ico" "$OUT/etc/esp-r/"
du -sh "$TOP"
