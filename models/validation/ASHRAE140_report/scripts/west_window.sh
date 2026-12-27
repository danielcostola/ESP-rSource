#!/bin/bash
# west_window.sh <run dir> : make and run copies 620W and 630W of cases 620 and 630 with the east
# window opaque. Used only for the solar radiation transmitted by the west window.
cd "$1" || exit 1
for c in 620 630; do
  rm -rf ${c}W; cp -r $c ${c}W; mv ${c}W/$c.cfg ${c}W/${c}W.cfg
  sed -i "s#^\*sblr .*#*sblr ./${c}W.res#" ${c}W/${c}W.cfg
  sed -i 's/^0,0,0,0,0,0,1,1$/0,0,0,0,0,0,1,0/' ${c}W/zones/$c.tmc
  (cd ${c}W; bps -file ${c}W.cfg -mode text -p default silent </dev/null >bps.log 2>&1; echo "${c}W rc $?")
done
