#!/bin/bash
# ESP-r homologation tests (used by .circleci/config.yml, also runnable by hand).
# Usage: tester/ci_tests.sh [ESP-r install folder, default /opt/esp-r] [log folder]
#        tester/ci_tests.sh <group> [ESP-r install folder] [log folder]
# The first form runs groups 1 to 4; the second one group only: validation,
# exemplars, prj-menus, documentation, ashrae140 or tm33 (in CI, one job each,
# in parallel). The group quick (pull requests into dev, Ubuntu packages) runs the
# quick check of prj (CEN tests and 4 exemplars) and the prj menus.
# 1. Validation, 2. Exemplars, ASHRAE 140-2023 and CIBSE TM33: the test suite of prj (self
#    testing > test suite), which compares the results with the limits in the
#    validation folder. Passes if prj says so.
# 3. prj menus: the validation/test_box_*.sh keystroke scripts build a model
#    from scratch through prj text menus. Each passes if prj exits with 0
#    within 120 s, does not run out of input ("EOF detected": the keys no
#    longer match the menus) and leaves no stray files named after keys.
# 4. Documentation: tester/doc_tests (see its README.md) follows the online
#    tutorials in prj. Passes if every documented key and option is found.
# Exit status 0 only if all pass. summary.txt in the log folder has the results
# in short, failures.txt the end of the log of each test that failed.

SET=main
case "$1" in validation|exemplars|prj-menus|documentation|ashrae140|tm33|quick) SET=$1; shift;; esac
ESP=${1:-/opt/esp-r}
LOG=${2:-$PWD/ci_logs}
export PATH="$ESP/bin:$PATH"
unset DISPLAY
mkdir -p "$LOG"
LOG=$(cd "$LOG" && pwd)   # absolute: tests below write logs from other folders
fail=0
run() {   # is this group to be run?
  [ $SET = main ] || [ $SET = "$1" ]
}
say() { echo "$1" | tee -a "$LOG/summary.txt"; }
: > "$LOG/summary.txt"
: > "$LOG/failures.txt"
detail() {   # detail <test> <log file> [lines]: end of the log of a failed test
  { echo "---- $1: last ${3:-40} lines of $(basename "$2")"
    tail -n "${3:-40}" "$2" 2>/dev/null | tr -d '\000\r' | cut -c1-200; echo; } >> "$LOG/failures.txt"
}

suite() {   # suite <name> <key>: one item of the test suite of prj
  echo "== $1"
  printf "c\ng\n$2\n-\n-\n-\n-\n" | prj -mode text > "$LOG/$1_prj.log" 2>&1
  rep=$(sed -n 's/^ *Report: //p' "$LOG/$1_prj.log" | tail -1)
  if [ -s "$rep" ]; then cp "$rep" "$LOG/$1_report.txt"
  else say "FAIL $1: prj did not finish"; detail "$1" "$LOG/$1_prj.log"; fail=1; return; fi
  res=$(sed '1,/^Summary/d' "$LOG/$1_report.txt" | grep -E '^(PASS|FAIL)')
  case "$res" in   # "known" marks results out of range for a known reason
    ''|*FAIL*) fail=1; grep -E '^FAIL| outside ' "$LOG/$1_report.txt" | grep -v known | sort -u | tee -a "$LOG/summary.txt"
               detail "$1" "$LOG/$1_report.txt" 400;;
    *) say "$res";;
  esac
}
[ $SET = ashrae140 ] && suite ashrae140 c
[ $SET = tm33 ] && suite tm33 d
run validation && suite validation b
run exemplars && suite exemplars e
[ $SET = quick ] && suite quick a

if run prj-menus || [ $SET = quick ]; then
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
