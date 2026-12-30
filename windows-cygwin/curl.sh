#!/bin/bash
# bin/curl of the Windows installation: the curl of Windows, which does not know Cygwin
# paths such as /tmp (prj gets the update notes with curl).
a=()
for x; do case "$x" in /*) x=$(cygpath -m "$x") ;; esac; a+=("$x"); done
exec "$(cygpath -S)/curl.exe" "${a[@]}"
