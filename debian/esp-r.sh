#!/bin/sh
# esp-r [module] [options]: run an ESP-r module (default prj).
# Examples: esp-r; esp-r -file model.cfg; esp-r bps -file model.cfg -mode text
ESPBIN=/usr/lib/esp-r/bin
PATH="$ESPBIN:$PATH"; export PATH

# First interactive run: say how to call the modules directly (once; the
# note is recorded in the ESP-r settings file; never in scripts).
cfg="${XDG_CONFIG_HOME:-$HOME/.config}/esp-r/settings"
if [ -t 2 ] && ! grep -q '^hint_module_path' "$cfg" 2>/dev/null; then
  cat >&2 <<EOT
ESP-r: modules run as "esp-r <module>" (e.g. esp-r bps, esp-r res, esp-r clm).
To call them directly (bps, res, ...), add this line to ~/.bashrc:
  export PATH=$ESPBIN:\$PATH
(this note is shown once)
EOT
  mkdir -p "$(dirname "$cfg")" && echo "hint_module_path 1   # shown" >> "$cfg"
fi

if [ $# -gt 0 ] && [ -x "$ESPBIN/$1" ] && [ ! -d "$ESPBIN/$1" ]; then
  m="$1"; shift
  exec "$ESPBIN/$m" "$@"
fi
exec "$ESPBIN/prj" "$@"
