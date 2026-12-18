#!/usr/bin/env python3
"""tm33_g7.py <G7 cfg folder> [sky model] [half-hour 0/1]: CIBSE TM33 G7 annual heating and
cooling (4 cases, 2 zones each) vs reference (heating +/-8 %, cooling +/-12 %).
Optional: *sim-toggle bld-sky-diffuse-model and *slr_half_hr written into a copy of the cfg."""
import subprocess, sys, re, os
REF = {'G7.1': ('conH_glA', 2592, 1025), 'G7.2': ('conH_glB', 3257, 449),
       'G7.3': ('conL_glA', 2653, 1236), 'G7.4': ('conL_glB', 3155, 474)}
d = sys.argv[1]; sky = sys.argv[2] if len(sys.argv) > 2 else None; hh = sys.argv[3] if len(sys.argv) > 3 else None
src = open(os.path.join(d, 'test_G7ptnhc_lay.cfg'), encoding='latin-1').read()
add = ''
if hh is not None: add += '*slr_half_hr  %s\n' % hh
if sky is not None: add += '*sim-toggle bld-sky-diffuse-model %s\n' % sky
src = re.sub(r'^(\*sps\s)', add.replace('\\', '\\\\') + r'\1', src, count=1, flags=re.M)
open(os.path.join(d, 'g7run.cfg'), 'w', encoding='latin-1').write(src)
subprocess.run(['bps', '-file', 'g7run.cfg', '-mode', 'text', '-p', 'annual', 'silent'], cwd=d,
               stdin=subprocess.DEVNULL, capture_output=True, timeout=3600)
out = subprocess.run(['res', '-file', 'test_G7ptnhc_lay.res', '-mode', 'text'], cwd=d, input='\nd\nf\n\n-\n-\n',
                     capture_output=True, text=True, timeout=600).stdout
z = {m.group(1): (float(m.group(2)), -float(m.group(3))) for m in
     re.finditer(r'^\s*\d+\s+T7[ab]_(\S+)\s+([-\d.]+)\s+[-\d.]+\s+[-\d.]+\s+([-\d.]+)', out, re.M)}
zz = {}
for m in re.finditer(r'^\s*\d+\s+(T7[ab]_\S+)\s+([-\d.]+)\s+[-\d.]+\s+[-\d.]+\s+([-\d.]+)', out, re.M):
    k = m.group(1)[4:]; h, c = zz.get(k, (0, 0)); zz[k] = (h + float(m.group(2)), c - float(m.group(3)))
n = 0
for case, (k, rh, rc) in REF.items():
    h, c = zz[k]; dh = (h - rh) / rh * 100; dc = (c - rc) / rc * 100; ok = abs(dh) <= 8 and abs(dc) <= 12; n += ok
    print('%s %s heat %6.0f (%5.0f, %+5.1f%%)  cool %6.0f (%5.0f, %+5.1f%%)  %s' % (case, k, h, rh, dh, c, rc, dc, 'PASS' if ok else 'FAIL'))
print('sky %s half-hour %s: %d/4 cases pass' % (sky, hh, n))
