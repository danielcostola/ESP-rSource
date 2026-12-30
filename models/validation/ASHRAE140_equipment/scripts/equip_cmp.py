#!/usr/bin/env python3
"""equip_cmp.py <ce_out.py output> <he_out.py output> : check ASHRAE 140-2023
(Addendum c) ranges, Tables A3-7 (CE total kWh) and A3-8/A3-7 (HE GJ, fan kWh)."""
import sys
def table(f):
    L = [l.split() for l in open(f) if l.strip()]
    h = L[0]; return {r[0]: dict(zip(h[1:], map(float, r[1:]))) for r in L[1:]}
ce, he = table(sys.argv[1]), table(sys.argv[2])
R = [('CE', 'Qtot', 'CE300', None, 33497, 37023), ('CE', 'Qtot', 'CE310', 'CE300', 2671, 6197),
     ('CE', 'Qtot', 'CE320', 'CE300', 2610, 6136), ('CE', 'Qtot', 'CE330', 'CE320', -766, 2760),
     ('CE', 'Qtot', 'CE330', 'CE300', 3697, 7223), ('CE', 'Qtot', 'CE340', 'CE300', 3172, 6698),
     ('CE', 'Qtot', 'CE330', 'CE340', -1393, 2133), ('CE', 'Qtot', 'CE350', 'CE300', -5354, -1828),
     ('CE', 'Qtot', 'CE360', 'CE300', 18084, 21610), ('CE', 'Qtot', 'CE400', 'CE300', -5783, -2179),
     ('CE', 'Qtot', 'CE410', 'CE300', -5929, -371), ('CE', 'Qtot', 'CE420', 'CE300', -3945, -419),
     ('CE', 'Qtot', 'CE430', 'CE300', -4762, -1236), ('CE', 'Qtot', 'CE440', 'CE300', -3694, -168),
     ('HE', 'Input', 'HE210', None, 49.86, 55.11), ('HE', 'Input', 'HE220', 'HE210', -5.48, -0.23),
     ('HE', 'Input', 'HE230', 'HE220', -9.10, -3.86), ('HE', 'Fans', 'HE210', None, 279.55, 308.98),
     ('HE', 'Fans', 'HE220', 'HE210', -30.21, -0.78), ('HE', 'Fans', 'HE230', 'HE220', 186.29, 216.78)]
n = {'CE': [0, 0], 'HE': [0, 0]}
for g, k, c, b, lo, hi in R:
    t = ce if g == 'CE' else he
    k2 = {'Qtot': 'Qtot'}.get(k, k)
    def val(x): return t[x.replace('CE', 'E') if x.replace('CE', 'E') in t else x][k2]
    v = val(c) - (val(b) if b else 0)
    ok = lo <= v <= hi; n[g][0] += ok; n[g][1] += 1
    print('%-14s %-6s %10.2f  [%9.2f, %9.2f]  %s' % (c + ('-' + b if b else ''), k, v, lo, hi, 'PASS' if ok else 'FAIL'))
print('CE %d/%d (need 12), HE %d/%d (need 5)' % (n['CE'][0], n['CE'][1], n['HE'][0], n['HE'][1]))
