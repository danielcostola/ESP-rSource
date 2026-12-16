#!/usr/bin/env python3
"""wy2_to_esp.py <file.WY2> <out.a> [year] : WYEC2 -> ESP-r ASCII weather (*CLIMATE 2, day lines)."""
import math, sys
L = [l for l in open(sys.argv[1], encoding='latin-1').read().splitlines() if l.strip()]
yr = int(sys.argv[3]) if len(sys.argv) > 3 else 1999
f = lambda r, a, b: int(r[a - 1:b])
def rh(t, td):
    es = lambda x: 611.2 * math.exp(17.62 * x / (243.12 + x))
    return max(1, min(100, round(100 * es(td) / es(t))))
out = ['*CLIMATE 2', '%-30s# site name' % 'WYEC2 %s' % L[0][:5], ' %d,45.00,0.00   # year, latitude, long diff' % yr,
       ' 1,2,3,0,4,5,6,7,8,9   # column numbers for each metric (as defined in climate.h)', ' 1,365    # period (julian days)']
day = 0
for r in L:
    mo, dy, hr = f(r, 9, 10), f(r, 11, 12), f(r, 13, 14)
    if hr == 1: out.append('* day %2d month %2d' % (dy, mo)); day += 1
    dni, dhi = round(f(r, 25, 28) / 3.6), round(f(r, 31, 34) / 3.6)
    t, td = f(r, 90, 93), f(r, 95, 98)
    wd, ws = f(r, 100, 102), f(r, 104, 107)
    tsc, osc, p = f(r, 109, 110), f(r, 112, 113), f(r, 84, 88) * 10
    out.append('%d,%d,%d,%d,%d,%d,%d,%d,%d' % (t, dhi, dni, ws, wd, rh(t / 10, td / 10), tsc, osc, p))
assert day == 365, day
open(sys.argv[2], 'w').write('\n'.join(out) + '\n')
print('days', day)
