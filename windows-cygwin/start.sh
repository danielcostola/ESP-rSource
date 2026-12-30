#!/bin/bash
# /etc/esp-r/start.sh of the Windows installation: sets the environment of the user and
# starts a program. Used by ESP-r.exe and esp-r.bat.
#   start.sh [--here] program [options]    --here: stay in the current folder
#   start.sh --terminal
# The home folder is the Windows profile of the user, seen as /home/<name> with no spaces
# (ESP-r does not accept them, nor long paths). The mount is only for the programs of this
# user and ends with them. Models go to the folder ESP-r of the profile.
export PATH=/usr/bin
sys=$(cygpath -u "${SYSTEMROOT:-C:\\Windows}")
export PATH="/opt/esp-r/bin:/usr/bin:$sys/System32:$sys" TMPDIR=/tmp SHELL=/bin/bash
unset LD_PRELOAD LD_LIBRARY_PATH BASH_ENV ENV

HOME=/home/$(printf %s "${USERNAME:-user}" | LC_ALL=C tr -c 'A-Za-z0-9._-' '_')
mount -f -o binary,user,noacl,posix=0 "$(cygpath -m "$USERPROFILE")" "$HOME" 2>/dev/null
[ -d "$HOME" ] || HOME=$(cygpath -u "$USERPROFILE")
export HOME USER="${HOME##*/}"

if [ "$1" = --here ]; then shift
else mkdir -p "$HOME/ESP-r"; cd "$HOME/ESP-r" || cd "$HOME"; fi
if [ "$1" = --terminal ]; then
  exec mintty -i /etc/esp-r/esp-r.ico -t 'Terminal (Cygwin)' /bin/bash -i
fi
exec "$@"
