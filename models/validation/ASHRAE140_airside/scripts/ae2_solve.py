#!/usr/bin/env python3
"""ae2_solve.py <workdir> <case> : steady state of a two-zone CV reheat case.
Newton-type updates of fixed coil duties (preheat 7.222 C when mixed air colder,
cooling coil 12.778 C at supply fan outlet, reheats to zone setpoints) and of the
flow ratios (OA = exhaust mass at zone states; zone returns = zone supply - exhaust;
return fan 249 Pa at 377.56 L/s ~ flow^2, eff 0.7). Prints coil loads (kW)."""
import csv, math, os, subprocess, sys
w, c = sys.argv[1], sys.argv[2]
B = os.path.dirname(os.path.abspath(__file__))
L = {'AE301': ('AE101', -2931.0, -2344.6, 21.1111, 22.2222, 0), 'AE303': ('AE103', 1465.4, 2344.6, 23.3333, 24.4444, 0),
     'AE305': ('AE105', 1465.4, 2344.6, 23.3333, 24.4444, 0), 'AE306': ('AE106', 1465.4, 2344.6, 23.3333, 24.4444, 0),
     'AE326': ('AE106', 1465.4, 2344.6, 23.3333, 24.4444, 1), 'AE345': ('AE105', 1465.4, 2344.6, 23.3333, 24.4444, 1)}
for k in ('AE301', 'AE305', 'AE306', 'AE326', 'AE345'): L[k.replace('AE3', 'AE4')] = L[k]
wx, qs1, qs2, tz1, tz2, econ = L[c]
vav = c.startswith('AE4')
v = lambda T, W: 0.287042 * (T + 273.15) * (1 + 1.607858 * W) / 101.325
h = lambda T, W: 1.006 * T + W * (2501 + 1.86 * T)
def wsat(T):
    ps = 0.61094 * math.exp(17.625 * T / (T + 243.04)); return 0.621945 * ps / (101.325 - ps)
P = dict(wx=wx, qs1=qs1, qs2=qs2, ql1=586.1, ql2=879.2, roa=0.37, r1=0.31, r2=0.32, fr=150., qp=0., qc=0., qh1=0., qh2=0.)
if econ: P.update(roa=0.999, r1=0.0005, r2=0.0005, fr=0.)
P.update(dict(qp=3000., qh1=7700., qh2=8400.) if qs1 < 0 else dict(qc=9000., qh1=2300., qh2=2500.))
if vav:
    P.update(f1=0.40, f2=0.60, vsup=0.33, roa=0.999, r1=0.0005, r2=0.0005, fr=0.) if qs1 < 0 else P.update(f1=0.45, f2=0.55, vsup=0.40, qh1=0., qh2=0., qc=4000.)
lim = lambda old, new: max(0., min(old + 3000., max(old - 3000., old + 0.8 * (new - old))))
def run():
    subprocess.run([sys.executable, os.path.join(B, 'ae2_model.py'), w, c] + ['%s=%s' % kv for kv in P.items()], check=True)
    subprocess.run(['bps', '-file', c + '.cfg', '-mode', 'text', '-p', 'ss', 'silent'], cwd=os.path.join(w, c), stdin=subprocess.DEVNULL, capture_output=True, timeout=900)
    r = list(csv.reader(open(os.path.join(w, c, 'out.csv')))); hh = [x.strip() for x in r[0]]
    rows = [x for x in r[1:] if len(x) >= len(hh) - 1 and x[0].strip()][-360:]
    A = {k: sum(float(x[i]) for x in rows) / len(rows) for i, k in enumerate(hh) if k}
    g = lambda n, q: A['plant:%s:node 1:%s' % (n, {'T': 'temperature (oC)', 'm': 'air flow (kg/s)', 'v': 'moisture flow (kg/s)'}[q])]
    return lambda n: (g(n, 'T'), g(n, 'v') / max(1e-9, g(n, 'm')), g(n, 'm'))
for it in range(30):
    S = run()
    Tm, Wm, ms = S('mix box'); Tp, _, _ = S('preheat'); Tcc, Wcc, _ = S('cool coil'); Tf, _, _ = S('sup fan')
    T1, W1, m1r = S('ret duct1'); T2, W2, m2r = S('ret duct2'); _, _, m1 = S('reheat1'); _, _, m2 = S('reheat2')
    cp = 1006 + 1860 * Wm
    print('it%d qp %.0f qc %.0f qh %.0f %.0f | Tm %.2f Tp %.2f Tcc %.2f Tf %.2f T1 %.2f T2 %.2f m1 %.3f m2 %.3f ms %.3f' % (it, P['qp'], P['qc'], P['qh1'], P['qh2'], Tm, Tp, Tcc, Tf, T1, T2, m1, m2, ms), file=sys.stderr)
    err = []
    e1, e2 = tz1 - T1, tz2 - T2; mret = m1r + m2r
    dTm = (mret / ms) * (m1r * e1 + m2r * e2) / max(mret, 1e-9)       # mixed air change once zones reach setpoint
    if Tm < 7.2222 or P['qp'] > 0:
        dTp = 7.2222 - Tp; P['qp'] = lim(P['qp'], P['qp'] + ms * cp * (dTp - dTm)); err.append(dTp if P['qp'] > 0 else 0)
    else: dTp = dTm
    if Tf > 12.7778 + 1e-3 or P['qc'] > 0:
        cpe = cp + (2501e3 * (wsat(Tcc + .05) - wsat(Tcc - .05)) / .1 if Wcc >= wsat(Tcc) - 2e-5 else 0.)
        dTf = 12.7778 - Tf; P['qc'] = lim(P['qc'], P['qc'] - ms * cpe * (dTf - dTp)); err.append(dTf if P['qc'] > 0 else 0)
    else: dTf = dTp
    if vav:
        mz = []
        for i, (e, Ti, tz, mi, ex) in enumerate(((e1, T1, tz1, m1, 0.09439 / v(T1, W1)), (e2, T2, tz2, m2, 0.14158 / v(T2, W2)))):
            Ts = S('reheat%d' % (i + 1))[0]; key = 'qh%d' % (i + 1)
            mn = mi * (Ti - Ts) / max(0.5, tz - (Tf + dTf))     # flow giving setpoint with new supply temp
            if P[key] <= 0 and mn > ex:
                mz.append(mi + 0.8 * (mn - mi)); P[key] = 0.
            else:
                mz.append(ex); P[key] = lim(P[key], P[key] + mi * cp * (e - dTf))
        mt = sum(mz); P['f1'], P['f2'] = mz[0] / mt, mz[1] / mt
        P['vsup'] *= mt / ms
        if not econ:
            P['r1'] = max(5e-4, (mz[0] - 0.09439 / v(T1, W1)) / mt); P['r2'] = max(5e-4, (mz[1] - 0.14158 / v(T2, W2)) / mt)
            P['roa'] = 1 - P['r1'] - P['r2']
    else:
        P['qh1'] = lim(P['qh1'], P['qh1'] + m1 * cp * (e1 - dTf)); P['qh2'] = lim(P['qh2'], P['qh2'] + m2 * cp * (e2 - dTf))
    err += [e1, e2]
    if not econ and not vav:
        moa = 0.09439 / v(T1, W1) + 0.14158 / v(T2, W2)
        P['roa'] = moa / ms; P['r1'] = (m1 - 0.09439 / v(T1, W1)) / ms; P['r2'] = (m2 - 0.14158 / v(T2, W2)) / ms
        pass
    if not econ and (m1r + m2r) > 1e-3:
        mret = m1r + m2r; vr = mret * v((T1 * m1r + T2 * m2r) / mret, W1); P['fr'] = vr * 249.0 * (vr / 0.37756) ** 2 / 0.7
    if it > 2 and max(abs(e) for e in err) < 0.002: break
Ti, Wi = (Tp, Wm); 
tot = ms * (h(Ti, Wi) - h(Tcc, Wcc)); sen = ms * (h(Ti, Wi) - h(Tcc, Wi))
print('%s it %d | preheat %.3f | cool tot %.3f sen %.3f lat %.3f | reheat1 %.3f reheat2 %.3f kW | Tmix %.2f Tpre %.2f Tcc %.2f Tsf %.3f Tz %.3f %.3f ms %.4f roa %.4f fr %.0f' % (
    c, it + 1, P['qp'] / 1000, tot, sen, tot - sen, P['qh1'] / 1000, P['qh2'] / 1000, Tm, Tp, Tcc, Tf, T1, T2, ms, P['roa'], P['fr']))
