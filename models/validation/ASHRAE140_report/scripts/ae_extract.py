#!/usr/bin/env python3
"""ae_extract.py <ASHRAE140_airside run dir> <out.json> : last-hour states of the air-side
cases from ESP-r's plant output (out.csv), and coil loads from the node enthalpies.
Humidity ratio = moisture flow / dry air flow; v and h from the psychrometric relations below."""
import csv, json, math, os, sys
d, out = sys.argv[1:3]
v = lambda T, W: 0.287042 * (T + 273.15) * (1 + 1.607858 * W) / 101.325 * 1000       # L/kg
h = lambda T, W: 1.006 * T + W * (2501 + 1.86 * T)                                   # kJ/kg = J/g
def rh(T, W):
    a = T + 273.15                                       # ASHRAE Handbook saturation pressure over water, Pa
    ps = math.exp(-5.8002206e3 / a + 1.3914993 - 4.8640239e-2 * a + 4.1764768e-5 * a * a - 1.4452093e-8 * a ** 3 + 6.5459673 * math.log(a))
    return 100 * W * 101325 / (0.621945 + W) / ps
R = {}
for c in sorted(x for x in os.listdir(d) if x[:2] == 'AE' and os.path.isdir(os.path.join(d, x))):
    r = list(csv.reader(open(os.path.join(d, c, 'out.csv')))); H = [x.strip() for x in r[0]]
    rows = [[float(y) for y in x[:len(H)] if y.strip()] for x in r[1:] if len(x) > 5]
    n = len(rows); pre = 0
    spec = [l for l in open(os.path.join(d, c, c + '.cfg'), encoding='latin-1') if 'ss' in l]
    def hr(i, k): b = rows[n - (k + 1) * SPH: n - k * SPH]; return sum(x[i] for x in b) / len(b)
    SPH = 60
    def g(comp, q, k=0): return hr(H.index('plant:%s:node 1:%s' % (comp, q)), k)
    def st(comp, k=0):
        m = g(comp, 'air flow (kg/s)', k); return [g(comp, 'temperature (oC)', k), g(comp, 'moisture flow (kg/s)', k) / max(m, 1e-9), m]
    two = c[2] != '2'
    loc = dict(oa='oa duct', ma='mix box', pco='preheat', cco='cool coil', sa='sup fan', z1s='reheat1', z2s='reheat2', z1='ret duct1', z2='ret duct2', rfi='ret junc', rfo='ret fan') if two \
        else dict(oa='oa duct', ma='mix box', hco='heat coil', cco='cool coil', sa='sup fan', z1='ret duct', rfi='ret duct', rfo='ret fan')
    S = {k: st(q) for k, q in loc.items()}
    drift = max(abs(st(q)[0] - st(q, 1)[0]) for q in loc.values())
    hin = 'pco' if two else 'hco'
    (Tm, Wm, m), (Th, Wh, _), (Tc, Wc, mc) = S['ma'], S[hin], S['cco']
    e = dict(heat=m * (h(Th, Wh) - h(Tm, Wh)), tot=mc * (h(Th, Wh) - h(Tc, Wc)), sen=mc * (h(Th, Wh) - h(Tc, Wh)), rhcco=rh(Tc, Wc), drift=drift, steps=n)
    e['lat'] = e['tot'] - e['sen']
    if two:
        for z in '12': Tz, Wz, mz = S['z%ss' % z]; e['reheat' + z] = mz * (h(Tz, Wz) - h(S['sa'][0], Wz))
    e['st'] = {k: [T, W * 1000, v(T, W), h(T, W), mm] for k, (T, W, mm) in S.items()}
    R[c] = e
    print(c, *('%s %.3f' % (k, e[k]) for k in ('heat', 'tot', 'sen', 'lat', 'rhcco', 'reheat1', 'reheat2', 'drift') if k in e), {k: [round(x, 3) for x in y] for k, y in e['st'].items()})
json.dump(R, open(out, 'w'), indent=0)
