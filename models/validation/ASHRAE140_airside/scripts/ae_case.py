#!/usr/bin/env python3
"""ae_case.py <workdir> <case> : build, solve and report one single-zone AE case.
Pass 1 with default OA fraction / return-fan heat, then recompute them from ESP-r's
own flows (OA mass = exhaust 94.39 L/s at zone state; return fan 249 Pa at 188.78 L/s,
~flow^2, eff 0.7) and solve again. Coil loads from node enthalpies."""
import os, re, subprocess, sys
w, c = sys.argv[1], sys.argv[2]
B = os.path.dirname(os.path.abspath(__file__))
CASES = {  # weather, sensible gain (W), zone T, coil, economizer OA fraction (None = min OA)
    'AE201': ('AE101', -2931.0, 21.1111, 'heat_coil', None),
    'AE205': ('AE105', 1465.0, 23.3333, 'cool_coil', None),
    'AE206': ('AE106', 1465.0, 23.3333, 'cool_coil', None),
    'AE226': ('AE106', 1465.0, 23.3333, 'cool_coil', 0.999),
    'AE245': ('AE105', 1465.0, 23.3333, 'cool_coil', 0.999)}
wx, qs, tz, coil, econ = CASES[c]
v = lambda T, W: 0.287042 * (T + 273.15) * (1 + 1.607858 * W) / 101.325
h = lambda T, W: 1.006 * T + W * (2501 + 1.86 * T)
def solve(roa, fr, q0, q1):
    subprocess.run([sys.executable, os.path.join(B, 'ae_model.py'), w, c, 'wx=%s' % wx, 'qs=%g' % qs, 'tz=%g' % tz,
                    'roa=%.5f' % roa, 'fr=%.3f' % fr], check=True, capture_output=True)
    xml = os.path.join(w, 'AE201', 'input.xml')
    if os.path.exists(xml) and c != 'AE201': open(os.path.join(w, c, 'input.xml'), 'w').write(open(xml).read())
    o = subprocess.run([sys.executable, os.path.join(B, 'ae_solve.py'), os.path.join(w, c), coil, str(tz), str(q0), str(q1)],
                       capture_output=True, text=True).stdout
    S = {}
    for l in o.splitlines()[1:]:
        k, val = l.rsplit(None, 1); S[k.strip()] = float(val)
    return o.splitlines()[0], S
st = lambda S, n: (S['%s:node 1:temperature (oC)' % n], S['%s:node 1:moisture flow (kg/s)' % n] / S['%s:node 1:air flow (kg/s)' % n])
q0, q1 = (2000., 8000.) if coil == 'heat_coil' else (500., 2500.)
roa, fr = (econ or 0.34), (0.0 if econ else 60.)
for p in (1, 2):
    line, S = solve(roa, fr, q0, q1)
    msup = S['sup fan:node 1:air flow (kg/s)']; Tz, Wz = st(S, 'ret duct')
    moa = 0.09439 / v(Tz, Wz); mret = msup - moa
    vr = mret * v(Tz, Wz); fr = vr * 249.0 * (vr / 0.18878) ** 2 / 0.7
    roa = econ or moa / msup
    if econ: fr = 0.0   # return fan heat leaves with the relief air
Ti, Wi = st(S, 'heat coil' if coil == 'cool_coil' else 'mix box'); To, Wo = st(S, coil.replace('_', ' '))
m = S['%s:node 1:air flow (kg/s)' % coil.replace('_', ' ')]
tot = m * (h(Ti, Wi) - h(To, Wo)); sen = m * (h(Ti, Wi) - h(To, Wi))
print(line)
print('%s %s total %.3f sensible %.3f latent %.3f kW | roa %.4f fr %.1f W | msup %.4f Tmix %.2f Tcoil %.2f Wcoil %.5f Wz %.5f' % (
    c, coil, abs(tot), abs(sen), abs(tot - sen), roa, fr, msup, S['mix box:node 1:temperature (oC)'], To, Wo, Wz))
