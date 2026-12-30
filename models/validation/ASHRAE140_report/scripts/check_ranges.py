#!/usr/bin/env python3
"""check_ranges.py <tf.json> <ce.json> <ae.json> [Addendum a text]
Compare the ESP-r results with the acceptance ranges of ASHRAE 140-2023 Annex A3 (annual and
steady-state ranges as narrowed by Addendum c; read from limits.txt, as prj does). With the text of Addendum a (not supplied here:
ASHRAE copyright) the hourly curves of Feb 1 and Jul 14 are checked too. "-" = not run."""
import json, math, os, re, sys
TF, CE, AE = (json.load(open(f)) if f != '-' else None for f in sys.argv[1:4])
n = {}
def line(g, name, q, v, lo, hi, nd, need=None):
    ok = lo - 1e-9 <= round(v, nd) <= hi + 1e-9; a = n.setdefault(g, [0, 0]); a[0] += ok; a[1] += 1
    print('%-14s %-14s %-8s %12.*f  [%.*f, %.*f]  %s' % (g, name, q, nd, v, nd, lo, nd, hi, 'PASS' if ok else 'FAIL'))
def val(x):                              # result <case>:<quantity>; None = not run
    c, q = x.split(':')
    if c[:2] == 'AE': return AE and AE[c][{'total': 'tot', 'sensible': 'sen'}.get(q, q)]
    if c[:2] in ('CE', 'HE'): return CE and (CE[c]['sums'][0] if q == 'total' else CE[c][q])
    return TF and TF[c][q]
for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'limits.txt')):
    w = l.split()
    if l.startswith('*group'): g = ' '.join(w[1:]).split(',')[0]
    if not w or l[0] in '#*' or val(w[0]) is None: continue
    line(g, w[0].split(':')[0] + ('-' + w[1].split(':')[0] if w[1] != '-' else ''), w[0].split(':')[1],
         val(w[0]) - (val(w[1]) if w[1] != '-' else 0) + 0., float(w[2]), float(w[3]), int(w[4]))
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
    for g, t, cs, cj in (('fabric low mass', 'Table A3-2 Low Mass Building—Hourly', '600 640 660 670 680 685 695', '600 660 670 680 685 695'),
                         ('fabric high mass', 'Table A3-5 High Mass Building—Hourly', '900 940 980 985 995', '900 980 985 995')):
        R = rows(t); cs, cj = cs.split(), cj.split()
        for j, (c, d) in enumerate([(c, 'feb1') for c in cs] + [(c, 'jul14') for c in cj]):
            x = [r[j] for r in R]; y = TF[c][d]; mx, my = sum(x) / 24, sum(y) / 24
            p = sum((a - mx) * (b - my) for a, b in zip(x, y)) / math.sqrt(sum((a - mx) ** 2 for a in x) * sum((b - my) ** 2 for b in y))
            e = math.sqrt(sum((a - b) ** 2 for a, b in zip(x, y)) / 24); mxe = float(lim[c][1 if d == 'feb1' else 2])
            ok = p >= lim[c][0] and e <= mxe; k = n.setdefault(g, [0, 0]); k[0] += ok; k[1] += 1
            print('%-14s %-14s %-8s r %.3f (min %.3f)  RMSE %.3f (max %.3f)  %s' % (g, c, d, p, lim[c][0], e, mxe, 'PASS' if ok else 'FAIL'))
need = lambda t: int(0.9 * t + 1e-9)
for g, (a, b) in n.items(): print('%-14s %d/%d (needed %d)  %s' % (g, a, b, need(b), 'PASS' if a >= need(b) else 'FAIL'))
