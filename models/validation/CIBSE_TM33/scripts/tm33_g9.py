#!/usr/bin/env python3
"""tm33_g9.py <res listing>: CIBSE TM33 G9 (air flow network) volume flows (L/s)
vs reference (TM33 G9 table, as in the 2009 ESRU report Table 2.32).
Tests 1-4 = hours 1-6, 7-12, 13-18, 19-24. Tolerance 5 % or 0.2 L/s (assumed)."""
import re, sys
REF = [('B1', -11.6, -20.6, -36.0, -20.4), ('B2', 16.6, 17.1, 29.9, 28.7), ('D1', -5.5, 3.4, 6.0, -9.2),
       ('B6', 26.4, 11.6, 13.6, 39.4), ('R1', -27.3, -11.7, -14.0, -40.7), ('B3', 13.8, 5.3, 9.0, 23.4),
       ('B4', -7.2, 10.5, 18.0, -17.4), ('D2', -12.7, -12.8, -21.4, -16.2), ('R2', -21.1, -23.4, -38.7, -23.7),
       ('B5', 8.3, 10.6, 17.2, 7.2)]
rows = [list(map(float, l.split()[1:11])) for l in open(sys.argv[1]) if re.match(r'\s*\d\dh\d\d\s', l)]
assert len(rows) == 24, len(rows)
worst = 0
print('conn  test   ref   ESP-r   diff')
TOL = lambda r: max(0.05 * abs(r), 0.2)
for c, (name, *ref) in enumerate(REF):
    for t in range(4):
        v = sum(r[c] for r in rows[6*t:6*t+6]) / 6
        d = v - ref[t]; worst = max(worst, abs(d))
        print('%-4s  %d  %6.1f  %6.2f  %+5.2f  %s' % (name, t + 1, ref[t], v, d, 'PASS' if abs(d) <= TOL(ref[t]) else 'FAIL'))
print('max |diff| %.2f L/s' % worst)
