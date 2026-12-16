#!/usr/bin/env python3
"""tm2_to_esp.py <file.TM2> <out.a> [year] : TMY2 -> ESP-r ASCII weather
(*CLIMATE 2, with day lines), for clm -act asci2bin."""
import sys
L = open(sys.argv[1], encoding='latin-1').read().splitlines()
yr = int(sys.argv[3]) if len(sys.argv) > 3 else 1999
t = L[0].split()
h = [t[0], '_'.join(t[1:-9])] + t[-9:]   # WBAN city... state tz N d m W d m elev
# header: WBAN city state tz lat(N d m) lon(W d m) elev
tz = int(h[3]); lat = int(h[5]) + int(h[6]) / 60.; lon = int(h[8]) + int(h[9]) / 60.
if h[4] == 'S': lat = -lat
if h[7] == 'W': lon = -lon
longdiff = lon - tz * 15.          # ESP-r: site longitude minus meridian (east +)
out = ['*CLIMATE 2', '%-30s# site name' % (h[1] + ' TMY2'), ' %d,%.2f,%.2f   # year, latitude, long diff' % (yr, lat, longdiff),
       ' 1,2,3,0,4,5,6,7,8,9   # column numbers for each metric (as defined in climate.h)', ' 1,365    # period (julian days)']
f = lambda r, a, b: int(r[a - 1:b])
day = 0
for r in L[1:]:
    if not r.strip(): continue
    mo, dy, hr = f(r, 4, 5), f(r, 6, 7), f(r, 8, 9)
    if hr == 1:
        out.append('* day %2d month %2d' % (dy, mo)); day += 1
    dni, dhi = f(r, 24, 27), f(r, 30, 33)
    tsc, osc = f(r, 60, 61), f(r, 64, 65)
    dbt, rh, p = f(r, 68, 71), f(r, 80, 82), f(r, 85, 88)
    wd, ws = f(r, 91, 93), f(r, 96, 98)
    out.append('%d,%d,%d,%d,%d,%d,%d,%d,%d' % (dbt, dhi, dni, ws, wd, rh, tsc, osc, p * 100))
assert day == 365, day
open(sys.argv[2], 'w').write('\n'.join(out) + '\n')
print('days', day, 'lat %.2f longdiff %.2f' % (lat, longdiff))
