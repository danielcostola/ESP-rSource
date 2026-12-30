#!/usr/bin/env python3
"""ce_mapfit.py <CE300MAP-ExpSI.csv> : fit ESP-r isys_type 5 curves (degC)
to the ASHRAE 140 CE300 performance map. Prints the hvac 'curves' line."""
import csv, sys
rows = list(csv.reader(open(sys.argv[1], encoding='latin-1')))
pts = []   # (odb, ewb, edb, tc, shc, kw)
blocks = {}
for i, r in enumerate(rows):
    for c, v in enumerate(r):
        if v.startswith('ODB'):
            blocks[c] = [float(r[c + 1]), None, {}]
        if v.startswith('(') and c in blocks:
            blocks[c][1] = {cc: float(r[cc]) for cc in range(c + 2, c + 11) if cc < len(r) and r[cc]}
    for c, b in blocks.items():
        if c + 1 < len(r) and r[c + 1] in ('TC', 'SHC', 'kW') and b[1]:
            if r[c + 1] == 'SHC': b[2]['ewb'] = float(r[c].rstrip('*'))
            for cc, edb in b[1].items():
                if cc < len(r) and r[cc]:
                    b[2].setdefault(edb, {})[r[c + 1]] = float(r[cc])
            if r[c + 1] == 'kW':
                for edb, d in b[2].items():
                    if edb != 'ewb' and len(d) == 3:
                        pts.append((b[0], b[2]['ewb'], edb, d['TC'], d['SHC'], d['kW']))
                b[2] = {}
pts = sorted(set(pts))
ODFAN = 0.93
rat = [p for p in pts if abs(p[0] - 35) < .01 and abs(p[1] - 19.444) < .01 and abs(p[2] - 26.667) < .01][0]
TCR, EIRR = rat[3], (rat[5] + ODFAN) / rat[3]
def lsq(X, y):
    n = len(X[0]); A = [[sum(x[i] * x[j] for x in X) for j in range(n)] + [sum(x[i] * t for x, t in zip(X, y))] for i in range(n)]
    for i in range(n):
        p = max(range(i, n), key=lambda k: abs(A[k][i])); A[i], A[p] = A[p], A[i]
        for k in range(n):
            if k != i:
                f = A[k][i] / A[i][i]; A[k] = [a - f * b for a, b in zip(A[k], A[i])]
    return [A[i][n] / A[i][i] for i in range(n)]
wet = [p for p in pts if p[4] < p[3] - 1e-6]
bq = lambda w, o: [1, w, w * w, o, o * o, w * o]
cap = lsq([bq(p[1], p[0]) for p in wet], [p[3] / TCR for p in wet])
eir = lsq([bq(p[1], p[0]) for p in wet], [(p[5] + ODFAN) / p[3] / EIRR for p in wet])
f = lambda c, w, o: sum(a * b for a, b in zip(c, bq(w, o)))
e1 = max(abs(f(cap, p[1], p[0]) * TCR / p[3] - 1) for p in wet)
e2 = max(abs(f(eir, p[1], p[0]) * EIRR * p[3] / (p[5] + ODFAN) - 1) for p in wet)
# part load: EIR-fPLR = PLR/CDF, CDF = 1-0.229(1-PLR); cubic through 0 fitted on 0..1
P = [i / 100 for i in range(101)]
plf = lsq([[1, x, x * x, x ** 3] for x in P], [x / (1 - 0.229 * (1 - x)) for x in P])
e3 = max(abs(sum(a * x ** k for k, a in enumerate(plf)) - x / (1 - 0.229 * (1 - x))) for x in P)
print('# points %d (wet %d); rating TC %.3f kW, COP(comp+ODfan) %.4f, SHR %.4f' % (len(pts), len(wet), TCR, 1 / EIRR, rat[4] / rat[3]))
print('# max rel error: cap %.3f eir %.3f; plf abs %.4f' % (e1, e2, e3))
print(' '.join('%.7g' % v for v in plf + cap + eir))
