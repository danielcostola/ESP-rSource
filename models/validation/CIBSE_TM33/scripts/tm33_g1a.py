#!/usr/bin/env python3
"""tm33_g1a.py <contents file from prj -act QA of test_G1A.cfg>: CIBSE TM33 G1A material properties
(conductivity, density, specific heat) vs the TM33 table (2009 report Table 2.1)."""
import re, sys
t = open(sys.argv[1]).read()
REF = {'Outer_brick_CIBSE_GuideA': (0.84, 1700, 800), 'cast_concrete_CIBSE_GuideA': (1.13, 2000, 1000),
 'Medium_weight_concrete_BS_EN1745': (1.15, 1800, 1000), 'Medium_no2_weight_concrete_BS_EN': (1.65, 2000, 1000),
 'Mineral_fibre_CIBSE_GuideA': (0.035, 30, 1000), 'Expanded_polysterene_CIBSE_Guide': (0.035, 25, 1400),
 'Plywood_sheathing_CIBSE_GuideA': (0.14, 530, 1800), 'Timber_board_BS_EN1745': (0.09, 300, 1600),
 'Timber_no2_board_BS_EN1745': (0.24, 1000, 1600), 'Asbestos_cement_iSBEM': (0.36, 700, 1000),
 'Brick_inner_leaf_iSBEM': (0.56, 1700, 1000), 'Carpet_iSBEM': (0.058, 20, 1000),
 'EPS_insul_50mm_iSBEM': (0.04, 15, 1300), 'Sandstone_iSBEM': (2.3, 2600, 1000)}
n = 0
for k, (c, r, s) in REF.items():
    m = re.search(r'^\s*\S+\s+[\d.]+\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s.*?\b' + re.escape(k), t, re.M)
    if not m: print('missing', k); continue
    cc, rr, ss = map(float, m.groups()); ok = abs(cc - c) < 1e-6 and rr == r and ss == s; n += ok
    print('%-34s k %.3f (%.3f) rho %g (%g) cp %g (%g) %s' % (k, cc, c, rr, r, ss, s, 'PASS' if ok else 'FAIL'))
print('%d/%d materials match' % (n, len(REF)))
