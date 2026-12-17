#!/bin/sh
# esp-r [module] [options]: run an ESP-r module (default prj).
# Examples: esp-r; esp-r -file model.cfg; esp-r bps -file model.cfg -mode text
ESPBIN=/usr/lib/esp-r/bin
PATH="$ESPBIN:$PATH"; export PATH
if [ $# -gt 0 ] && [ -x "$ESPBIN/$1" ] && [ ! -d "$ESPBIN/$1" ]; then
  m="$1"; shift
  exec "$ESPBIN/$m" "$@"
fi
exec "$ESPBIN/prj" "$@"
