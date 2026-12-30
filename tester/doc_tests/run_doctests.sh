#!/bin/bash
# run_doctests.sh <esp-r install> [tests file] [out dir]
# Documentation tests: each line of the tests file follows one tutorial of the
# online ESP-r documentation (appdocs.esru.strath.ac.uk) in prj text mode.
# Line format: name|doc page|model dir (in install)|cfg|keys (\n separated)|labels
# model and cfg may be NONE: prj starts with no model in an empty folder.
# labels: ";;"-separated texts that the doc quotes (key letter + option text).
# A label "FILE:<path>" checks that the file exists and is not empty.
# Each must appear in prj's output, so a change of letter or wording fails the test.
ESP=$(realpath "$1"); T=$(realpath "${2:-$(dirname "$0")/doc_tests.txt}")
OUT=$(realpath -m "${3:-$(dirname "$0")/o}"); mkdir -p "$OUT"; : > "$OUT/result.txt"
export PATH="$ESP/bin:$PATH"; unset DISPLAY; export GFORTRAN_UNBUFFERED_ALL=y
nok=0; nbad=0; i=0; declare -A DIR KEEP   # short folder names: prj refuses paths over 72 chars
while IFS='|' read -r name page model cfg keys labels; do
  [ -z "$name" ] || [ "${name:0:1}" = "#" ] && continue
  i=$((i+1))
  if [ "${model:0:1}" = "@" ]; then   # continue in the folder of an earlier test: @<test>/<subfolder>
    t=${model:1}; t=${t%%/*}; DIR[$name]=${DIR[$t]}
    if ! cd "$OUT/${DIR[$t]}/${model#*/}" 2>/dev/null; then
      echo "FAIL $name ($page): earlier test $t left no model" >> "$OUT/result.txt"; nbad=$((nbad+1)); continue; fi
  else
    DIR[$name]=t$i; W="$OUT/t$i"; rm -rf "$W"; mkdir -p "$W"; if [ "$model" = NONE ]; then mkdir -p "$W/m/cfg"; else cp -r "$ESP/$model" "$W/m"; fi; cd "$W/m/cfg" || continue
  fi
  FA=(-file "$cfg"); [ "$cfg" = NONE ] && FA=()
  printf '%b\n-\n-\n-\n-\n-\n-\n' "$keys" > keys.txt
  timeout 60 prj -mode text "${FA[@]}" < keys.txt > prj_$name.log 2>&1; rc=$?
  why=""; [ $rc -ne 0 ] && why="prj exit $rc"
  IFS=';' read -ra L <<< "${labels//;;/;}"
  for l in "${L[@]}"; do
    [ -z "$l" ] && continue
    if [ "${l:0:5}" = "FILE:" ]; then [ -s "${l:5}" ] || why="${why:+$why; }no file ${l:5}"; continue; fi
    grep -a -q -F -- "$l" prj_$name.log || why="${why:+$why; }missing \"$l\""
  done
  if [ -z "$why" ]; then echo "OK   $name" >> "$OUT/result.txt"; nok=$((nok+1))
  else echo "FAIL $name ($page): $why" >> "$OUT/result.txt"; nbad=$((nbad+1)); fi
done < "$T"
# Keep the folders of failed tests only.
for n in "${!DIR[@]}"; do grep -q "^FAIL $n " "$OUT/result.txt" && KEEP[${DIR[$n]}]=1; done
for d in "$OUT"/t*/; do [ -n "${KEEP[$(basename "$d")]}" ] || rm -rf "$d"; done
echo "$nok OK, $nbad FAIL"; grep '^FAIL' "$OUT/result.txt"
[ $nbad -eq 0 ]
