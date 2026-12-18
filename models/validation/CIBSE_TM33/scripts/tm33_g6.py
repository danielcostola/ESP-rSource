#!/usr/bin/env python3
"""tm33_g6.py <G6 cfg folder>: CIBSE TM33 G6 steady-state room heat loss, tests A1 A2 B1 B2.
Runs bps (preset default) and res on PATH; compares surface 1-7 and air temperatures
(+/-0.2 K) and fabric, infiltration and total heat loss (+/-2.5 %) with the TM33 reference
(as in the 2009 ESRU report, Tables 2.21 and 2.22). Fabric loss = heating - infiltration loss."""
import subprocess, sys, re
REF = {'A1': ([20.5, 20.6, 20.5, 19.4, 20.9, 20.2, 11.1], 22.2, 542, 121, 663),
       'A2': ([20.8, 21.0, 20.8, 19.7, 20.9, 20.8, 11.2], 21.3, 556, 117, 673),
       'B1': ([20.2, 19.0, 19.0, 19.2, 20.8, 19.7, 11.0], 22.8, 831, 496, 1327),
       'B2': ([20.9, 19.6, 19.5, 19.8, 21.0, 20.9, 11.3], 21.2, 862, 465, 1327)}
KEYS = 'libb\nc\ng\n"\nb\nb\ni\na\n-\n*\n-\nh\na\nf\na\n!\n\n-\n-\n-\n-\n'   # surfaces, heating, infiltration
KEYA = 'libb\nc\ng\nb\na\n-\n!\n\n-\n-\n-\n-\n'   # air temperature
d = sys.argv[1]; npass = nall = 0
for c, (ts, ta, fab, inf, tot) in REF.items():
    subprocess.run(['bps', '-file', 'G6_%s.cfg' % c, '-mode', 'text', '-p', 'default', 'silent'], cwd=d,
                   stdin=subprocess.DEVNULL, capture_output=True, timeout=1200)
    out = subprocess.run(['res', '-mode', 'text'], cwd=d, input=KEYS, capture_output=True, text=True, timeout=120).stdout
    row = [l.split() for l in out.splitlines() if re.match(r'\s*09h30\s', l)][0]
    v = list(map(float, row[1:]))            # surf 1-7, heating W, infiltration W
    surf, heat, infl = v[0:7], v[7], -v[8]
    outa = subprocess.run(['res', '-mode', 'text'], cwd=d, input=KEYA, capture_output=True, text=True, timeout=120).stdout
    air = float([l.split() for l in outa.splitlines() if re.match(r'\s*09h30\s', l)][0][1])
    chk = [(('T%d' % (i + 1)), surf[i], ts[i], abs(surf[i] - ts[i]) <= 0.2 + 0.05) for i in range(7)]
    chk.append(('Tair', air, ta, abs(air - ta) <= 0.25))
    for nm, val, ref in (('fabric', heat - infl, fab), ('infilt', infl, inf), ('total', heat, tot)):
        chk.append((nm, val, ref, abs(val - ref) <= 0.025 * ref))
    ok = sum(x[3] for x in chk); npass += ok; nall += len(chk)
    print('%s  %d/%d  ' % (c, ok, len(chk)) + '  '.join('%s %.1f/%.1f%s' % (n, a, r, '' if p else '*') for n, a, r, p in chk))
print('G6: %d/%d values within tolerance (* = outside); temperatures +/-0.2 K on 0.1 K rounding, losses +/-2.5 %%' % (npass, nall))
