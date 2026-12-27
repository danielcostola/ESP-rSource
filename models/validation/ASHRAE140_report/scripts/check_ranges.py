#!/usr/bin/env python3
"""check_ranges.py <tf.json> <ce.json> <ae.json> [Addendum a text]
Compare the ESP-r results with the acceptance ranges of ASHRAE 140-2023 Annex A3 (annual and
steady-state ranges as narrowed by Addendum c). With the text of Addendum a (not supplied here:
ASHRAE copyright) the hourly curves of Feb 1 and Jul 14 are checked too. "-" = not run."""
import json, math, re, sys
TF, CE, AE = (json.load(open(f)) if f != '-' else None for f in sys.argv[1:4])
F = {('600', None): (4.1, 4.77, 5.32, 6.51), ('610', '600'): (-0.15, 0.30, -2.17, -0.89), ('620', '600'): (-0.09, 0.46, -2.21, -1.62),
     ('630', '620'): (0.01, 0.74, -1.88, -0.64), ('640', '600'): (-1.98, -1.46, -0.56, 0.03), ('650', '600'): (None, None, -1.51, -0.92),
     ('660', '600'): (-1.18, -0.05, -3.27, -2.09), ('670', '600'): (0.77, 2.48, 0.13, 0.84), ('680', '600'): (-2.44, -2.0, -0.12, 0.94),
     ('685', '600'): (0.33, 0.77, 2.58, 3.55), ('695', '685'): (-2.39, -1.94, -0.55, 0.65), ('900', None): (1.16, 2.27, 2.2, 2.67),
     ('900', '910'): (-0.4, -0.17, 0.76, 1.33), ('920', '900'): (1.51, 1.92, 0.08, 0.48), ('930', '920'): (0.44, 1.0, -1.40, -0.34),
     ('940', '900'): (-0.81, -0.33, -0.19, 0.06), ('950', '900'): (None, None, -2.06, -1.47), ('960', '900'): (0.60, 1.48, -1.76, -1.31),
     ('980', '900'): (-1.64, -1.01, 0.62, 1.86), ('985', '900'): (0.62, 0.79, 3.46, 4.23), ('995', '985'): (-1.76, -1.14, 0.39, 1.31)}
E = [('CE', 0, 'CE300', None, 33497, 37023), ('CE', 0, 'CE310', 'CE300', 2671, 6197), ('CE', 0, 'CE320', 'CE300', 2610, 6136), ('CE', 0, 'CE330', 'CE320', -766, 2760),
     ('CE', 0, 'CE330', 'CE300', 3697, 7223), ('CE', 0, 'CE340', 'CE300', 3172, 6698), ('CE', 0, 'CE330', 'CE340', -1393, 2133), ('CE', 0, 'CE350', 'CE300', -5354, -1828),
     ('CE', 0, 'CE360', 'CE300', 18084, 21610), ('CE', 0, 'CE400', 'CE300', -5783, -2179), ('CE', 0, 'CE410', 'CE300', -5929, -371), ('CE', 0, 'CE420', 'CE300', -3945, -419),
     ('CE', 0, 'CE430', 'CE300', -4762, -1236), ('CE', 0, 'CE440', 'CE300', -3694, -168), ('HE', 'input', 'HE210', None, 49.86, 55.11), ('HE', 'input', 'HE220', 'HE210', -5.48, -0.23),
     ('HE', 'input', 'HE230', 'HE220', -9.10, -3.86), ('HE', 'fans', 'HE210', None, 279.55, 308.98), ('HE', 'fans', 'HE220', 'HE210', -30.21, -0.78), ('HE', 'fans', 'HE230', 'HE220', 186.29, 216.78)]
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
n = {}
def line(g, name, q, v, lo, hi, nd, need=None):
    ok = lo - 1e-9 <= round(v, nd) <= hi + 1e-9; a = n.setdefault(g, [0, 0]); a[0] += ok; a[1] += 1
    print('%-14s %-14s %-8s %12.*f  [%.*f, %.*f]  %s' % (g, name, q, nd, v, nd, lo, nd, hi, 'PASS' if ok else 'FAIL'))
for (c, b), r in F.items() if TF else ():
    for i, k in enumerate(('heat', 'cool')):
        if r[2 * i] is not None: line('TF low mass' if c[0] == '6' else 'TF high mass', c + ('-' + b if b else ''), k, TF[c][k] - (TF[b][k] if b else 0), r[2 * i], r[2 * i + 1], 2)
for g, k, c, b, lo, hi in E if CE else ():
    v = lambda x: CE[x]['sums'][0] if g == 'CE' else CE[x][k]
    line(g, c + ('-' + b if b else ''), 'total' if g == 'CE' else k, v(c) - (v(b) if b else 0), lo, hi, 0 if g == 'CE' else 2)
Q = dict(H='heat', P='heat', T='tot', S='sen', Z1='reheat1', Z2='reheat2')
for q, L in T.items() if AE else ():
    for name, lo, hi in L:
        a, _, b = name.partition('-'); line('AE', name, Q[q], AE[a][Q[q]] - (AE[b][Q[q]] if b else 0) + 0., lo, hi, 2)
if TF and len(sys.argv) > 4:
    L = open(sys.argv[4]).read().splitlines(); num = lambda s: [float(x.replace('–', '-')) for x in re.findall(r'[–-]?\d+\.\d+', s)]
    def rows(t):
        i = next(k for k, l in enumerate(L) if re.search(t, l)); R = []
        for l in L[i:i + 60]:
            m = re.match(r'\s*(\d{1,2})\s+(.*)', l)
            if m and len(num(m.group(2))) >= 5: R.append(num(m.group(2)))
            if len(R) == 24: return R
    lim = {}
    for t in ('Table A3-3 Low Mass Building—Time Series', 'Table A3-6 High Mass Building—Time Series'):
        i = next(k for k, l in enumerate(L) if t in l)
        for l in L[i:i + 20]:
            m = re.match(r'\s*Case (\d{3}).*?\s(0\.8\d+)\s+(\d\.\d+)\s+(\d\.\d+|n/a)', l)
            if m: lim[m.group(1)] = (float(m.group(2)), m.group(3), m.group(4))
    for g, t, cs, cj in (('TF low mass', 'Table A3-2 Low Mass Building—Hourly', '600 640 660 670 680 685 695', '600 660 670 680 685 695'),
                         ('TF high mass', 'Table A3-5 High Mass Building—Hourly', '900 940 980 985 995', '900 980 985 995')):
        R = rows(t); cs, cj = cs.split(), cj.split()
        for j, (c, d) in enumerate([(c, 'feb1') for c in cs] + [(c, 'jul14') for c in cj]):
            x = [r[j] for r in R]; y = TF[c][d]; mx, my = sum(x) / 24, sum(y) / 24
            p = sum((a - mx) * (b - my) for a, b in zip(x, y)) / math.sqrt(sum((a - mx) ** 2 for a in x) * sum((b - my) ** 2 for b in y))
            e = math.sqrt(sum((a - b) ** 2 for a, b in zip(x, y)) / 24); mxe = float(lim[c][1 if d == 'feb1' else 2])
            ok = p >= lim[c][0] and e <= mxe; k = n.setdefault(g, [0, 0]); k[0] += ok; k[1] += 1
            print('%-14s %-14s %-8s r %.3f (min %.3f)  RMSE %.3f (max %.3f)  %s' % (g, c, d, p, lim[c][0], e, mxe, 'PASS' if ok else 'FAIL'))
need = lambda t: int(0.9 * t + 1e-9)
for g, (a, b) in n.items(): print('%-14s %d/%d (needed %d)  %s' % (g, a, b, need(b), 'PASS' if a >= need(b) else 'FAIL'))
