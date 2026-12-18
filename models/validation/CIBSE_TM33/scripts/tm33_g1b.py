#!/usr/bin/env python3
"""tm33_g1b.py <G1B folder>: TM-33_London/Manchester/Edinburgh_deprecated.a weather files (ASCII):
CIBSE TM33 G1B climate data checks (2009 report Tables 2.3 and 2.4)."""
import sys, os, re
d = sys.argv[1]
def load(f):
    days = {}; cur = None
    for l in open(os.path.join(d, f)):
        m = re.match(r'\* day\s+(\d+) month\s+(\d+)', l)
        if m: cur = (int(m.group(2)), int(m.group(1))); days[cur] = []; continue
        if cur and re.match(r'\s*-?\d+,', l):
            t, dif, glo, ws, wd, rh = [float(x) for x in l.split(',')[:6]]
            days[cur].append((t / 10, dif, glo, ws / 10))
    return days
def mmean(days, mon, i): v = [h[i] for (m, _), hs in days.items() if m == mon for h in hs]; return sum(v) / len(v)
REF = {  # city: (var, basis, ref, 2009)
 'London': [('T', (1, 6, 10), 6.1, 6.1), ('T', (7, 15, 14), 19.1, 19.1), ('Tm', 2, 4.5, 4.5), ('W', (1, 6, 10), 5.66, 5.7), ('W', (7, 15, 14), 4.63, 4.6),
            ('Wm', 11, 3.46, 3.4), ('G', (1, 6, 10), 59, 59), ('G', (7, 15, 14), 336, 336), ('Gm', 7, 212, 211.7)],
 'Manchester': [('T', (1, 6, 10), -1.3, -1.3), ('T', (7, 15, 14), 15.3, 15.3), ('Tm', 2, 4.8, 4.8), ('W', (1, 6, 10), 2.06, 2.1), ('W', (7, 15, 14), 4.63, 4.6),
         ('Wm', 11, 3.24, 3.2), ('G', (1, 6, 10), 67, 67), ('G', (7, 15, 14), 238, 238), ('Gm', 7, 194, 193.8)],
 'Edinburgh': [('T', (1, 6, 10), 6.6, 6.6), ('T', (7, 15, 14), 14.6, 14.6), ('Tm', 2, 2.7, 2.7), ('W', (1, 6, 10), 7.2, 7.2), ('W', (7, 15, 14), 3.09, 3.1),
          ('Wm', 11, 4.92, 4.9), ('G', (1, 6, 10), 54, 54), ('G', (7, 15, 14), 210, 210), ('Gm', 7, 189, 189.5)]}
IDX = {'T': 0, 'G': 2, 'W': 3}
TOL = {'T': 0.1, 'W': 0.1, 'G': 1.0}
n = tot = 0
for city, checks in REF.items():
    days = load('TM-33_%s_deprecated.a' % city)
    for var, basis, ref, e9 in checks:
        k = var[0]
        v = mmean(days, basis, IDX[k]) if var.endswith('m') else days[(basis[0], basis[1])][basis[2] - 1][IDX[k]]
        ok = abs(v - ref) <= TOL[k] + 0.051; n += ok; tot += 1
        print('%-6s %-3s %-12s %8.2f  ref %7.2f  2009 %7.2f  %s' % (city, var, basis, v, ref, e9, 'PASS' if ok else 'FAIL'))
lon = load('TM-33_London_deprecated.a')[(7, 15)]
T24 = [14, 13.3, 12.2, 11, 11.5, 12.1, 13.2, 15.1, 16.9, 17.8, 17.5, 18.3, 19.2, 19.1, 19.4]
G24 = [0, 0, 0, 0, 30, 155, 332, 420, 619, 385, 239, 379, 610, 336, 287]
D24 = [0, 0, 0, 0, 20, 54, 131, 98, 110, 269, 231, 360, 409, 334]
m24 = sum(abs(lon[i][0] - T24[i]) < 0.051 for i in range(len(T24))) + sum(abs(lon[i][2] - G24[i]) < 0.6 for i in range(len(G24))) \
      + sum(abs(lon[i][1] - D24[i]) < 0.6 for i in range(len(D24)))
print('London 15 July hourly (hours 1-15 known from the report): %d/%d values identical' % (m24, len(T24) + len(G24) + len(D24)))
print('%d/%d Table 2.3 values within tolerance' % (n, tot))
