#!/usr/bin/env python3
"""ae_cmp.py <ae200_results.txt> <ae300_results.txt> <ae400_results.txt> : check ASHRAE 140-2023
(Addendum c) air-side ranges, Tables A3-8..A3-13 (54 range cases)."""
import re, sys
R = {}
for f in sys.argv[1:4]:
    for l in open(f):
        c = l.split()[0]
        if ' heat_coil total' in l: R[c] = dict(H=float(re.search(r'total ([-\d.]+)', l).group(1)))
        elif ' cool_coil total' in l:
            m = re.search(r'total ([-\d.]+) sensible ([-\d.]+)', l); R[c] = dict(T=float(m.group(1)), S=float(m.group(2)))
        else:
            g = lambda k: float(re.search(k + r' ([-\d.]+)', l).group(1))
            R[c] = dict(P=g('preheat'), T=g('cool tot'), S=g('sen'), Z1=g('reheat1'), Z2=g('reheat2'))
T = {'P': [('AE301', 2.80, 4.20), ('AE401', 9.75, 10.77), ('AE301-AE401', -7.67, -6.16)], 'H': [('AE201', 7.94, 8.78)],
     'T': [('AE205', 1.82, 2.01), ('AE245-AE205', .20, .39), ('AE206', 2.54, 2.85), ('AE226-AE206', .55, .82), ('AE305', 8.77, 9.85),
           ('AE305-AE405', 4.55, 5.75), ('AE345-AE305', -.15, .79), ('AE345-AE445', 4.76, 6.01), ('AE306', 13.65, 15.08),
           ('AE306-AE406', 5.42, 6.86), ('AE326-AE306', 5.68, 7.12), ('AE326-AE426', 11.21, 12.65), ('AE405', 3.90, 4.31),
           ('AE445-AE405', -.15, .26), ('AE406', 7.81, 8.82), ('AE426-AE406', .20, 1.02)],
     'S': [('AE205', 1.82, 2.01), ('AE245-AE205', .20, .39), ('AE206', 1.62, 1.79), ('AE226-AE206', -.23, -.06), ('AE305', 8.77, 9.85),
           ('AE305-AE405', 4.55, 5.75), ('AE345-AE305', -.15, .79), ('AE345-AE445', 4.76, 6.01), ('AE306', 8.30, 9.37),
           ('AE306-AE406', 4.64, 5.73), ('AE326-AE306', -.91, -.01), ('AE326-AE426', 4.27, 5.31), ('AE405', 3.90, 4.31),
           ('AE445-AE405', -.15, .26), ('AE406', 3.45, 3.82), ('AE426-AE406', -.22, .14)],
     'Z1': [('AE301', 7.23, 8.10), ('AE401', 4.27, 4.72), ('AE301-AE401', 2.70, 3.60), ('AE305', 1.92, 2.46), ('AE345-AE305', -.11, .11),
            ('AE306', 1.92, 2.48), ('AE326-AE306', -.11, .11), ('AE405', 0, 0), ('AE406', 0, 0)],
     'Z2': [('AE301', 7.77, 8.81), ('AE401', 4.63, 5.12), ('AE301-AE401', 2.87, 3.93), ('AE305', 2.02, 2.71), ('AE345-AE305', -.12, .12),
            ('AE306', 2.02, 2.74), ('AE326-AE306', -.12, .12), ('AE405', 0, 0), ('AE406', 0, 0)]}
name = dict(P='preheat', H='heating coil', T='cooling total', S='cooling sensible', Z1='zone 1 reheat', Z2='zone 2 reheat')
n = t = 0
for k, rows in T.items():
    for case, lo, hi in rows:
        a, *b = case.split('-'); val = R[a][k] - (R[b[0]][k] if b else 0)
        ok = lo - 1e-9 <= round(val, 2) <= hi + 1e-9; n += ok; t += 1
        print('%-17s %-12s %8.3f  [%6.2f, %6.2f]  %s' % (name[k], case, val, lo, hi, 'PASS' if ok else 'FAIL'))
print('AE %d/%d (need 48)' % (n, t))
