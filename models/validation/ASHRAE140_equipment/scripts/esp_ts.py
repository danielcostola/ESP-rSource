#!/usr/bin/env python3
"""esp_ts.py <model dir> <res file> <d1> <m1> <d2> <m2> <var> [var ...]
Hourly values of res variables (IGET: 1 zone dbT, 8 heat, 9 cool, 13 RH)
for zone 1, via res -act recover with a PIF (style 4, hourly averages)."""
import os, subprocess, sys
d, res, d1, m1, d2, m2 = sys.argv[1:7]; vs = sys.argv[7:]
avg = os.environ.get("ESP_AVG", "4    1")
dat = os.path.abspath(os.path.join(d, 'ts.dat')); pif = os.path.join(d, 'ts.pif')
data = ''.join(f"*data     {v}    1    0    0    1   -3    6    2\n" for v in vs)
open(pif, 'w').write(f"*Performance information file\n1 {dat} #\nts d\n  4 # style\n*period\n    {d1}    {m1}    0\n    {d2}    {m2}   24\n    {avg}\n"
                     f"*filters\n   0  -1   0 X\n*metlist\n{data}*slab x\n*glab z1\n*end\n# ---\n")
if os.path.exists(dat): os.remove(dat)
subprocess.run(['res', '-file', res, '-mode', 'text', '-act', 'recover', 'silent', '-actf', 'ts.pif'], cwd=d,
               stdin=subprocess.DEVNULL, capture_output=True, timeout=600)
print(open(dat).read())
