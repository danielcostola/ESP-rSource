#!/bin/bash
#echo 'script to display g-values as per Tm33:2006'

prj -file G5.cfg -mode text << QQQ > gvalview.text
b
d
a
# #choose construction type
a #clear - clear
-
b
-
b
-
# #choose construction type
b #clear - low emissivity
-
b
-
c
-
# #choose construction type
c #absorbing - low emissivity
-
d
-
c
-
# #choose construction type
d #high perf - clear
-
e
-
b
-
# #choose construction type
e #clear - clear - clear
-
b
-
b
-
b
-
# #choose construction type
f #clear - clear
-
b
-
b
-
# #choose construction type
g #clear - low emissivity
-
b
-
c
-
# #choose construction type
h #absorbing - low emissivity
-
d
-
c
-
# #choose construction type
i #high perf - clear
-
e
-
b
-
# #choose construction type
j #clear - clear - clear
-
b
-
b
-
b
-
-
-
-
QQQ

echo 'G-value for the ten glazing systems of test G5 TM33:2006 are:'
grep 'G-value is' ./gvalview.text

rm -f gvalview.text
