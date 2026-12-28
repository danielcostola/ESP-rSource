#!/bin/bash
# ESP-r homologation tests (used by .circleci/config.yml, also runnable by hand).
# Usage: tester/ci_tests.sh [ESP-r install folder, default /opt/esp-r] [log folder]
#        tester/ci_tests.sh <group> [ESP-r install folder] [log folder]
# The first form runs groups 1 to 4; the second one group only: validation,
# exemplars, prj-menus, documentation or ashrae140 (in CI, one job each, in
# parallel). ashrae140 (needs python3) replaces the 1995 BESTEST cases, which
# stay available in prj. The group quick (pull requests into dev, Ubuntu
# packages) runs three CEN tests (QUICK_CEN), the
# exemplars of QUICK and the prj menus.
# 1. Validation: prj runs the CEN tests of validation/stds_list.
#    Passes if the number of results inside their ranges is not below MIN_INSIDE.
# 2. Exemplars: every model in training/exemplars is simulated for 1 day
#    (first preset, end date set to the start date) on a copy of training/.
#    Passes if bps exits with 0 within TIMEOUT seconds.
# 3. prj menus: the validation/test_box_*.sh keystroke scripts build a model
#    from scratch through prj text menus. Each passes if prj exits with 0
#    within 120 s, does not run out of input ("EOF detected": the keys no
#    longer match the menus) and leaves no stray files named after keys.
# 4. Documentation: tester/doc_tests (see its README.md) follows the online
#    tutorials in prj. Passes if every documented key and option is found.
# Exit status 0 only if all pass. summary.txt in the log folder has the results
# in short, failures.txt the end of the log of each test that failed.

MIN_INSIDE=110   # CEN results inside range on 2026-12-28 (dev); raise it when results improve
MIN_ASHRAE=113    # same for ASHRAE 140-2023 (of 114; outside: 900-910 annual heating)
TIMEOUT=600       # seconds per exemplar
MIN_QUICK=60      # CEN results of the group quick, all of them
QUICK_CEN='a\nb\nc'   # conduction, long-wave radiation, solar shading
QUICK="basic/cfg/bld_basic.cfg cellular_various/cfg/cellular_natv.cfg cellular_various/cfg/cellular_pv.cfg simple/cfg/bld_simple.cfg"

SET=main
case "$1" in validation|exemplars|prj-menus|documentation|ashrae140|quick) SET=$1; shift;; esac
ESP=${1:-/opt/esp-r}
LOG=${2:-$PWD/ci_logs}
export PATH="$ESP/bin:$PATH"
unset DISPLAY
mkdir -p "$LOG"
LOG=$(cd "$LOG" && pwd)   # absolute: tests below write logs from other folders
fail=0
run() {   # is this group to be run?
  [ $SET = main ] || [ $SET = "$1" ] || { [ $SET = quick ] && [ "$1" != documentation ]; }
}
say() { echo "$1" | tee -a "$LOG/summary.txt"; }
: > "$LOG/summary.txt"
: > "$LOG/failures.txt"
detail() {   # detail <test> <log file> [lines]: end of the log of a failed test
  { echo "---- $1: last ${3:-40} lines of $(basename "$2")"
    tail -n "${3:-40}" "$2" 2>/dev/null | tr -d '\000\r' | cut -c1-200; echo; } >> "$LOG/failures.txt"
}

# ---- ASHRAE 140-2023 (on its own)
if [ $SET = ashrae140 ]; then
  python3 "$ESP/validation/ASHRAE140_report/scripts/run_tests.py" all -m $MIN_ASHRAE -o "$LOG/ashrae140_report.txt"
  rc=$?
  if [ -s "$LOG/ashrae140_report.txt" ]; then grep -E 'needed|FAIL|^PASS' "$LOG/ashrae140_report.txt" > "$LOG/summary.txt"
  else say "FAIL ASHRAE 140-2023: the tests did not finish"; fi
  [ $rc -eq 0 ] || detail "ASHRAE 140-2023" "$LOG/ashrae140_report.txt" 200
  exit $rc
fi

if run validation; then
# ---- 1. validation standards (prj: self testing > BESTEST > CEN group > all its tests > report to file)
echo "== Validation standards ($ESP/validation/stds_list)"
rm -f /tmp/Stand_tests.txt
CEN='*'
[ $SET = quick ] && CEN=$QUICK_CEN && MIN_INSIDE=$MIN_QUICK
printf "c\nb\ng\n$CEN\n-\na\n\n-\n-\n-\n-\n" | prj -mode text > "$LOG/validation_prj.log" 2>&1
if [ -s /tmp/Stand_tests.txt ]; then
  cp /tmp/Stand_tests.txt "$LOG/validation_report.txt"
  inside=$(grep -c ' inside ' "$LOG/validation_report.txt")
  outside=$(grep -c ' outside ' "$LOG/validation_report.txt")
else
  inside=0; outside=0
fi
if [ "$inside" -ge "$MIN_INSIDE" ] && [ "$inside" -gt 0 ]; then
  say "PASS validation: $inside results inside range, $outside outside (minimum $MIN_INSIDE inside)"
else
  say "FAIL validation: $inside results inside range, $outside outside (minimum $MIN_INSIDE inside)"
  # name each result out of range, with its test
  awk '/^Test:/{sub(/^Test: */,""); t=$0} / outside /{print "FAIL " t ": " $0}' "$LOG/validation_report.txt" 2>/dev/null | tee -a "$LOG/summary.txt"
  say "     see validation_report.txt and validation_prj.log"
  if [ -s "$LOG/validation_report.txt" ]; then detail validation "$LOG/validation_report.txt" 400
  else detail validation "$LOG/validation_prj.log"; fi
  fail=1
fi
fi

if run exemplars; then
# ---- 2. exemplars, 1 day each, on a copy of training/
echo "== Exemplars ($ESP/training/exemplars), 1 day each"
WORK=$(mktemp -d)
cp -r "$ESP/training" "$WORK/"
nok=0; nbad=0; nskip=0
: > "$LOG/exemplars.txt"
LIST=$(awk '$1=="*cfg"{sub(".*/training/","",$2); print $2}' "$ESP/training/exemplars" | sort -u)
[ $SET = quick ] && LIST=$QUICK
for cfg in $LIST; do
  f="$WORK/training/$cfg"; d=$(dirname "$f"); b=$(basename "$f")
  name=$(awk '$1=="*set"{print $11; exit}' "$f" 2>/dev/null)
  if [ -z "$name" ]; then
    echo "SKIP $cfg (no simulation preset)" >> "$LOG/exemplars.txt"; nskip=$((nskip+1)); continue
  fi
  # *set startup zts pts save ats startD startM endD endM name -> end date = start date
  awk '$1=="*set" && !done {$9=$7; $10=$8; done=1} {print}' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
  lg="$LOG/exemplar_$(echo "$cfg" | tr '/' '_').log"
  t0=$(date +%s)
  (cd "$d" && timeout "$TIMEOUT" bps -mode text -file "$b" -p "$name" silent < /dev/null > "$lg" 2>&1)
  rc=$?; dt=$(( $(date +%s) - t0 ))
  if [ $rc -eq 0 ]; then
    echo "OK   $cfg (${dt}s)" >> "$LOG/exemplars.txt"; nok=$((nok+1))
  else
    [ $rc -eq 124 ] && why="timeout ${TIMEOUT}s" || why="exit $rc"
    echo "FAIL $cfg ($why): $(grep -a -m1 -i -E 'error|fatal|segmentation' "$lg" | cut -c1-100)" >> "$LOG/exemplars.txt"
    nbad=$((nbad+1)); detail "$cfg ($why)" "$lg"
  fi
done
rm -rf "$WORK"
grep -E '^FAIL' "$LOG/exemplars.txt" | tee -a "$LOG/summary.txt"
if [ $nok -eq 0 ] && [ $nbad -eq 0 ]; then
  say "FAIL exemplars: none ran, $nskip skipped; check $ESP/training"
  fail=1
elif [ $nbad -eq 0 ]; then
  say "PASS exemplars: $nok ran 1 day with exit 0, $nskip skipped (no preset)"
else
  say "FAIL exemplars: $nbad failed, $nok ran, $nskip skipped (no preset); see exemplars.txt, exemplar_*.log"
  fail=1
fi
fi

if run prj-menus; then
# ---- 3. prj menus: test_box chain, in order, on a scratch folder
echo "== prj menus (validation/test_box_*.sh)"
WORK=$(mktemp -d)
cp "$ESP"/validation/test_box_*.sh "$WORK/"
nbad=0; n=0
for s in register dbmanage dbmadd_sg dbmadd_ptn create_zone define_control flow variant edit; do
  lg="$LOG/prj_$s.log"; n=$((n+1))
  (cd "$WORK" && timeout 120 sh "test_box_$s.sh" "$ESP/bin" < /dev/null > "$lg" 2>&1)
  rc=$?; why=""
  [ $rc -eq 124 ] && why="timeout 120s"
  [ -z "$why" ] && [ $rc -ne 0 ] && why="exit $rc"
  [ -z "$why" ] && grep -a -q 'EOF detected' "$lg" && why="out of sync with menus (EOF detected)"
  stray=$(ls "$WORK/test_box/cfg" 2>/dev/null | grep -E '^-$|#')
  [ -z "$why" ] && [ -n "$stray" ] && why="stray file '$stray' (a key was taken as a file name)"
  if [ -n "$why" ]; then say "FAIL prj test_box_$s: $why; see prj_$s.log"; nbad=$((nbad+1)); detail "prj test_box_$s ($why)" "$lg" 60; fi
done
rm -rf "$WORK"
if [ $nbad -eq 0 ]; then
  say "PASS prj menus: $n test_box scripts in sync, no crash"
else
  say "FAIL prj menus: $nbad of $n scripts failed (later scripts depend on earlier ones)"
  fail=1
fi
fi

# ---- 4. documentation tests (online tutorials followed in prj)
D=$(dirname "$0")/doc_tests
if run documentation && [ -x "$D/run_doctests.sh" ]; then
  echo "== Documentation tests ($D)"
  "$D/run_doctests.sh" "$ESP" "$D/doc_tests.txt" "$LOG/doc_tests" > "$LOG/doc_tests.txt" 2>&1
  rc=$?
  r=$(grep -m1 " OK, " "$LOG/doc_tests.txt")
  if [ $rc -eq 0 ]; then
    say "PASS documentation: $r"
  else
    grep '^FAIL' "$LOG/doc_tests.txt" | tee -a "$LOG/summary.txt"
    for l in "$LOG"/doc_tests/t*/m/cfg/prj_*.log; do
      n=$(basename "$l" .log); grep -q "^FAIL ${n#prj_} " "$LOG/doc_tests.txt" && detail "documentation ${n#prj_}" "$l" 60
    done
    say "FAIL documentation: $r; see doc_tests.txt, doc_tests/ (README: the page or the code changed)"
    fail=1
  fi
fi
exit $fail
