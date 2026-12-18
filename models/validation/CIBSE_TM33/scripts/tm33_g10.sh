#!/bin/sh
# tm33_g10.sh <G10/cfg folder>: CIBSE TM33 G10 air handling units AHU1-3.
# Needs London_CIBSE.try in ../dbs (CIBSE data, not distributed). Runs bps with
# the cfg presets (AHU1/2: 1-7 July, 1800 plant steps/h; AHU3: 4-10 Jan, 450),
# lists plant results with res (same selections as the 2009 ESRU scripts) and
# integrates the energies with awk_sc_1..3.
cd "${1:-.}" || exit 1
bps -file G10-1.cfg -mode text -p default silent < /dev/null > /dev/null 2>&1
printf '\ne\nlibp-G1\na\na\n-\na\nd\n-\na\nf\n-\na\ne\n-\nh\na\n-\na\n-\nh\nb\n-\na\n-\nh\nc\n-\nc\n-\n*\n>\ntest-G1.dat\nnone\n^\nb\n!\n>\n-\n-\n' | res -mode text -file libb-G1 > /dev/null 2>&1
echo "AHU1 (ref: cooling 12348, heating 5461, fans 1132 kWh)"; awk -f awk_sc_1 < test-G1.dat
bps -file G10-2.cfg -mode text -p test silent < /dev/null > /dev/null 2>&1
printf '\ne\nlibp-G2\nh\ng\n-\na\n-\nh\nd\n-\na\n-\nh\ne\n-\na\n-\nh\nc\n-\na\n-\na\nj\n-\na\nk\n-\n*\n>\ntest-G2.dat\n\n!\n>\n-\n-\n' | res -mode text -file libb-G2 > /dev/null 2>&1
echo "AHU2 (ref: cooling 11744, heating 5579, fans 1698 kWh)"; awk -f awk_sc_2 < test-G2.dat
bps -file G10-3.cfg -mode text -p win silent < /dev/null > /dev/null 2>&1
printf '\ne\nG10-3.plr\nh\na\n-\na\n-\nh\nc\n-\nb\n-\nh\nb\n-\na\n-\nh\nd\n-\na\n-\na\nb\n-\nc\ne\n-\n*\n>\ntest-G3.dat\nnone\n^\nc\n!\n>\n-\n-\n' | res -mode text -file G10-3.res > /dev/null 2>&1
echo "AHU3 (ref: heating 10914, fans 1698, humidifier 4083 kWh)"; awk -f awk_sc_3 < test-G3.dat
