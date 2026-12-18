#!/usr/bin/env python3
"""tm33_g4.py <G4 cfg folder>: CIBSE TM33 G4 solar shading. ish shading synopsis (July) of the window
surface 'test' in zones test_1..test_6 (shd files must be up to date: ish -act update_silent per zone);
direct shading fraction at full hours vs TM33 references and 2009 ESP-r 11.6 values (tolerance 0.05 assumed)."""
import subprocess, sys, re, os
d = sys.argv[1]; ISH = os.environ.get('ISH', 'ish')
REF = {1: {7: (1.00, 1.00), 8: (.44, .43), 9: (.72, .71), 10: (.72, .69), 11: (.63, .60), 12: (.60, .60), 13: (.62, .60)},
       2: {7: (1.00, 1.00), 8: (.56, .57), 9: (.27, .26), 10: (.04, .04), 11: (0, 0), 12: (0, 0), 13: (0, 0)},
       3: {7: (1.00, 1.00), 8: (1.00, 1.00), 9: (.99, .99), 10: (.76, .73), 11: (.63, .60), 12: (.60, .60), 13: (.62, .60)},
       4: {7: (1.00, 1.00), 8: (0, 0), 9: (0, 0), 10: (.04, .08), 11: (.24, .25), 12: (.30, .30), 13: (.26, .30)},
       5: {7: (0, 0), 8: (.10, .10), 9: (.26, .25), 10: (.55, .55), 11: (.96, .96), 12: (.95, .95), 13: (1.00, 1.00)},
       6: {7: (1.00, 1.00), 8: (1.00, 1.00), 9: (.98, 1.00), 10: (.40, .40), 11: (0, 0), 12: (0, 0), 13: (1.00, 1.00)}}
TOL = 0.05
npass = ntot = 0
for k, ref in REF.items():
    out = subprocess.run([ISH, '-mode', 'text', '-file', 'TM33_g4.cfg', '-zone', 'test_%d' % k], cwd=d, timeout=300,
                         input='\nh\n7\n' + 'y\n' * 12 + '-\n-\n-\n', capture_output=True, text=True).stdout
    m = re.search(r'Surface\s+\d+ \((?:test|window)\)\n(.*?)Averages', out, re.S)
    if not m: print('Test', k, 'no output for surface test'); continue
    val = {}
    for line in m.group(1).splitlines():
        h = re.match(r'\s*(\d+):00\s+(.*)', line)
        if not h: continue
        hr, rest = int(h.group(1)), h.group(2)
        if 'shaded' in rest.lower() and 'fully' in rest.lower(): val[hr] = 1.0
        elif 'sun' in rest.lower(): val[hr] = None
        else:
            p = re.match(r'\s*([\d.]+)%', rest); val[hr] = float(p.group(1)) / 100 if p else None
    for hr, (r, e9) in sorted(ref.items()):
        v = val.get(hr); ntot += 1
        ok = v is not None and abs(v - r) <= TOL + 1e-9; npass += ok
        print('Test %d %02d:00  ESP-r %s  ref %.2f  2009 %.2f  %s' % (k, hr, '%.2f' % v if v is not None else ' -- ', r, e9, 'PASS' if ok else 'FAIL'))
print('%d/%d within +/-%.2f' % (npass, ntot, TOL))
