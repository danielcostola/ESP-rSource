#!/usr/bin/env python3
"""tm33_g8.py <cfg folder> [res file]: CIBSE TM33 G8 overheating hours (resultant temperature) per zone,
thresholds 27..35 C, via res 'enquire > hours above a value'. Prints zone a, zone b and their mean per case,
with the 2009 reference ranges and ESP-r 11.6 values (report Table, G8.1-G8.4 = conH_glA, conH_glB, conL_glA, conL_glB)."""
import subprocess, sys, re, os
d = sys.argv[1]; resf = sys.argv[2] if len(sys.argv) > 2 else 'test_G7ptnhc_lay.res'
RES = os.environ.get('RES', 'res')
CASES = {'G8.1': 'conH_glA', 'G8.2': 'conH_glB', 'G8.3': 'conL_glA', 'G8.4': 'conL_glB'}
REF = {  # threshold: {case: (lo, hi, esp-r 2009)}  (None = no reference)
 27: {'G8.2': (600, None, 937)},
 28: {'G8.2': (340, 600, 513), 'G8.4': (500, 650, 625)},
 29: {'G8.2': (170, 350, 241), 'G8.4': (300, 440, 375)},
 30: {'G8.1': (510, 700, 677), 'G8.2': (100, 200, 151), 'G8.4': (160, 270, 212)},
 31: {'G8.1': (300, 430, 364), 'G8.2': (20, 110, 50), 'G8.3': (525, 600, 561), 'G8.4': (80, 150, 117)},
 32: {'G8.1': (150, 270, 183), 'G8.2': (0, 50, 0), 'G8.3': (350, 420, 380), 'G8.4': (40, 80, 50)},
 33: {'G8.1': (75, 150, 106), 'G8.2': (0, 20, 0), 'G8.3': (200, 300, 230), 'G8.4': (15, 40, 20)},
 34: {'G8.1': (20, 75, 24), 'G8.2': (0, 0, 0), 'G8.3': (120, 175, 125), 'G8.4': (0, 20, 0)},
 35: {'G8.1': (0, 30, 0), 'G8.3': (50, 110, 65), 'G8.4': (0, 10, 0)},
}
def hours(t):
    out = subprocess.run([RES, '-file', resf, '-mode', 'text'], cwd=d, capture_output=True, text=True, timeout=900,
                         input='\nd\nc\nb\ne\n-\n%g\n-\n-\n-\n-\n-\n' % t).stdout
    return {m.group(1): float(m.group(2)) for m in
            re.finditer(r'^(T\d[ab]_\S+)\s+[-\d.]+\s+\S+\s+[-\d.]+\s+\S+\s+[-\d.]+\s+([\d.]+)\s+[\d.]+\s+[\d.]+', out, re.M)}
npass = ntot = 0
for t in sorted(REF):
    h = hours(t)
    for case, k in CASES.items():
        a = next((v for z, v in h.items() if z.endswith(k) and z[2] == 'a'), None)
        b = next((v for z, v in h.items() if z.endswith(k) and z[2] == 'b'), None)
        if a is None: continue
        r = REF[t].get(case)
        line = '>%d %s  a %6.1f  b %6.1f  mean %6.1f' % (t, case, a, b, (a + b) / 2)
        if r:
            lo, hi, e9 = r; m = (a + b) / 2
            ok = m >= lo - 0.5 and (hi is None or m <= hi + 0.5); npass += ok; ntot += 1
            line += '   ref %s-%s  2009 %d  %s' % (lo, hi if hi is not None else '', e9, 'PASS' if ok else 'FAIL')
        print(line)
print('%d/%d reference values within range (mean of zones a and b)' % (npass, ntot))
