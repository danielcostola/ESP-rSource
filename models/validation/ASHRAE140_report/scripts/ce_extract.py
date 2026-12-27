#!/usr/bin/env python3
"""ce_extract.py <ASHRAE140_equipment run dir> <out.json> : CE300-CE440 and HE210-HE230
quantities of Std140_CE_b_Output and Std140_HE_Output, from ESP-r's plant output (out.csv,
h3kreports) and zone temperature / RH from res (hourly averages)."""
import csv, json, math, os, re, subprocess, sys
d, out = sys.argv[1:3]
MON = 'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'.split(); DM = [31,28,31,30,31,30,31,31,30,31,30,31]
def date(h):
    a, hr = divmod(h, 24)
    for m, n in enumerate(DM):
        if a < n: return MON[m], a + 1, hr + 1
        a -= n
psat = lambda t: 611.2 * math.exp(17.62 * t / (243.12 + t))
hum = lambda t, rh, p: 0.62198 * rh / 100 * psat(t) / (p - rh / 100 * psat(t))
def wetb(t, w, p):                       # adiabatic saturation by bisection
    a, b = -40., t
    for _ in range(50):
        m = (a + b) / 2; ws = hum(m, 100, p)
        if ((2501 - 2.326 * m) * ws - 1.006 * (t - m)) / (2501 + 1.86 * t - 4.186 * m) > w: b = m
        else: a = m
    return m
ext = lambda x, f: [f(x), *date(x.index(f(x)))]
def zone(c, end, hours):
    p = os.path.join(d, c); dat = os.path.abspath(os.path.join(p, 'z.dat')); resf = [f for f in os.listdir(p) if f.endswith('.res')][0]
    for avg in ('4    1', '1    0', '1    1', '2    1', '6    1'):
        open(os.path.join(p, 'z.pif'), 'w').write('*Performance information file\n1 %s #\nts d\n  4 # style\n*period\n    1    1    0\n   %s   24\n    %s\n*filters\n   0  -1   0 X\n*metlist\n'
            '*data     1    1    0    0    1   -3    6    2\n*data    13    1    0    0    1   -3    6    2\n*slab x\n*glab z1\n*end\n# ---\n' % (dat, end, avg))
        if os.path.exists(dat): os.remove(dat)
        subprocess.run(['res', '-file', resf, '-mode', 'text', '-act', 'recover', 'silent', '-actf', 'z.pif'], cwd=p, stdin=subprocess.DEVNULL, capture_output=True, timeout=300)
        r = [[float(x) for x in l.split(',')] for l in open(dat) if re.match(r'\s*\d+\.\d+,', l)] if os.path.exists(dat) else []
        if len(r) in (hours - 1, hours): break
    assert len(r) in (hours - 1, hours), (c, len(r))
    if len(r) < hours: r.append(r[-1])
    return [x[1] for x in r], [x[2] for x in r]
R = {}
for c in sorted(x for x in os.listdir(d) if x[:2] in ('CE', 'HE')):
    rows = list(csv.reader(open(os.path.join(d, c, 'out.csv')))); H = [x.strip() for x in rows[0] if x.strip()]
    data = [[float(y) for y in x[:len(H)]] for x in rows[1:] if len(x) >= len(H) and x[0].strip()]
    col = lambda k: next(i for i, n in enumerate(H) if k in n)
    if c[0] == 'C':
        assert len(data) % 8760 == 0, (c, len(data)); s = len(data) // 8760
        hr = lambda k: [sum(data[i * s + j][col(k)] for j in range(s)) / s for i in range(8760)]
        qc, od, idf = hr('energy input:cooling'), hr('outdoor fan power'), hr('circulation fans:fuel use:energy input')
        t, sn, la = hr('cooling:total'), hr('cooling:sensible'), hr('cooling:latent')
        odb, orh, pr = hr('dry bulb temperature'), hr('relative humidity'), hr('ambient air press')
        T, RH = zone(c, '31   12', 8760); W = [hum(a, b, p) for a, b, p in zip(T, RH, pr)]; OW = [hum(a, b, p) for a, b, p in zip(odb, orh, pr)]
        tot = [a + b for a, b in zip(qc, idf)]; k = lambda x: sum(x) / 1000
        full = max(t); cop = [a / b if b > 0 and a > 0.01 * full else None for a, b in zip(t, qc)]; ok = [x for x in cop if x]
        e = dict(sums=[k(tot), k(qc) - k(od), k(od), k(idf), k(t), k(sn), k(la)], means=[k(t) / k(qc), sum(T) / 8760, sum(W) / 8760, sum(RH) / 8760],
                 out=[sum(odb) / 8760, sum(OW) / 8760], mx=[ext(x, max) for x in (tot, sn, la, t)], mxout=[ext(odb, max), ext(OW, max)],
                 cop=[[max(ok), *date(cop.index(max(ok)))], [min(ok), *date(cop.index(min(ok)))]],
                 idb=[ext(T, max), ext(T, min)], w=[ext(W, max), ext(W, min)], rh=[ext(RH, max), ext(RH, min)], patm=[min(pr), max(pr)])
        if c == 'CE300':
            a = (sum(DM[:5]) + 27) * 24; e['jun28'] = []
            for i in range(a, a + 24):                # mixed air: 15 % outdoor air by mass
                eT = .85 * T[i] + .15 * odb[i]; eW = .85 * W[i] + .15 * OW[i]
                e['jun28'].append([qc[i] - od[i], od[i], t[i], sn[i], la[i], W[i], t[i] / qc[i] if qc[i] else '', odb[i], eT, wetb(eT, eW, pr[i]), OW[i]])
        print(c, [round(x, 1) for x in e['sums']], [round(x, 4) for x in e['means']], e['cop'], e['idb'], e['w'], e['rh'], e['mx'][0], flush=True)
    else:
        dt = 2160 * 3600. / len(data); S = lambda k: sum(x[col(k)] for x in data)
        T, _ = zone(c, '31    3', 2160)
        e = dict(load=S('thermal output:heating') * dt / 1e9, input=S('energy input:heating') * dt / 1e9, fuel=S('natural gas:amount') / len(data),
                 fans=(S('circulation fans:fuel use:energy input') / 3.6e6 + S('furnace:fuel use:electricity:amount')) * dt, T=[sum(T) / 2160, max(T), min(T)])
        print(c, e, flush=True)
    R[c] = e
json.dump(R, open(out, 'w'), indent=0)
