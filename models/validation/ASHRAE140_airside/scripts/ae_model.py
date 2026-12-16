#!/usr/bin/env python3
"""ae_model.py <outdir> <case> [key=value ...] : ESP-r model of an ASHRAE 140
air-side case (single zone), adiabatic zone with fixed sensible (negative =
heating load) and latent gains, plant: oa/return ducts, return fan heat,
mixing box, heating coil, cooling coil (flux, PID), supply fan, supply duct."""
import os, sys
out, c = sys.argv[1], sys.argv[2]
P = dict(qs=-2931.0, ql=586.1, tz=21.111, wx='AE101', roa=0.3422, vsup=0.28317, fs=201.46, fr=59.6,
         hsp=29.316, csp=99.0, hmode='heat')
for kv in sys.argv[3:]:
    k, v = kv.split('='); P[k] = float(v) if k not in ('wx', 'hmode') else v
d = os.path.join(out, c); os.makedirs(d, exist_ok=True)
geo = """*Geometry 1.1,GEN,zone # tag version, format, zone name
*date Tue Dec 15 12:00:00 2026  # latest file modification
AE zone 8x6x2.7 m adiabatic
*vertex,0.0,0.0,0.0  #   1
*vertex,8.0,0.0,0.0  #   2
*vertex,8.0,6.0,0.0  #   3
*vertex,0.0,6.0,0.0  #   4
*vertex,0.0,0.0,2.7  #   5
*vertex,8.0,0.0,2.7  #   6
*vertex,8.0,6.0,2.7  #   7
*vertex,0.0,6.0,2.7  #   8
*edges,4,1,2,6,5  #  1
*edges,4,2,3,7,6  #  2
*edges,4,3,4,8,7  #  3
*edges,4,4,1,5,8  #  4
*edges,4,5,6,7,8  #  5
*edges,4,1,4,3,2  #  6
""" + ''.join('*surf,S%d,%s,-,-,-,adiab,OPAQUE,ADIABATIC,0,0  #   %d\n' % (i, 'VERT' if i < 5 else ('CEIL' if i == 5 else 'FLOR'), i) for i in range(1, 7)) + """*insol,3,0,0,0  # default insolation distribution
*shad_calc,none  # no temporal shading requested
*insol_calc,none  # no insolation requested
*base_list,1,6,    48.00 0  # zone base list
"""
con = ["# thermophysical properties"] + ['     1,     0  #  %d' % i for i in range(1, 7)] + ["# k rho cp t"]
con += ['     0.04000,      12.0,     840.0,  0.1000,   0,   0.00, 0.00000, 0.00000  #  %d   1' % i for i in range(1, 7)]
con += ["# e in", ' ' + ','.join(['0.90'] * 6), "# e out", ' ' + ','.join(['0.90'] * 6),
        "# a in", ' ' + ','.join(['0.60'] * 6), "# a out", ' ' + ','.join(['0.60'] * 6)]
cnn = "*connections for zone\n*Date Tue Dec 15 12:00:00 2026\n      6   # number of connections\n" + \
      ''.join('   1   %d   5   0   0  #    %d adiabatic\n' % (i, i) for i in range(1, 7))
g = '   3,   0,  24, %9.1f, %8.1f,  0.000,  1.000' % (P['qs'], P['ql'])
opr = "*Operations 2.0\n*date Tue Dec 15 12:00:00 2026\n# operations\nfixed zone loads\n   0     0.000     0.000     0.000\n" + \
      "     1\n   0, 24,    0.000    0.000    0    0.000\n" * 3 + ("     1\n%s\n" % g) * 3 + "# Labels for gains\n Occupt       Lights       Equipt\n"
def comp(i, name, code, desc, ctl, data):
    L = ['#-> %3d, %s' % (i, desc), '  %-14s %3d' % (name, code), '    %d        # control variables' % len(ctl)]
    L += ['   %.7f' % v for v in ctl] + ['    %d' % len(data)] + ['    %12.5f' % v for v in data]
    return L
duct = [1.0, 500., 0.0, 0.3, 1.0, 0.07]    # tiny mass, UA 0 (adiabatic)
pl = ['ESP-r plant file version 2 written on: Tue Dec 15 12:00:00 2026', '# Project title:', 'ASHRAE 140 %s' % c,
      '# Total no. of specified components and simulation type', '    8    3']
pl += comp(1, 'oa_duct', 6, 'air duct; 1 node model', [], duct)
pl += comp(2, 'ret_duct', 6, 'air duct; 1 node model', [], duct)
pl += comp(3, 'ret_fan', 5, 'air heating coil; 1 node model ; flux control', [P['fr']], [2.0, 500., 0.0])
pl += comp(4, 'mix_box', 1, 'air mixing box or converging junction; 1 node model', [], [2.0, 500., 0.0])
pl += comp(5, 'heat_coil', 5, 'air heating coil; 1 node model ; flux control', [0.0], [2.0, 500., 0.0])
pl += comp(6, 'cool_coil', 4, 'air cooling coil; 1 node model ; flux control', [0.0], [2.0, 500., 0.0])
pl += comp(7, 'sup_fan', 3, 'centrifugal fan, 1 node model ; flow control', [P['vsup']], [2.0, 500., 0.0, P['fs'], P['vsup'], 0.7])
pl += comp(8, 'sup_duct', 6, 'air duct; 1 node model', [], duct)
r = P['roa']
pl += ['# The following is a list of component connections.', '  9          # Total number of connections',
       '# receiving       node  conncn sending          node  diversion  suppl1   suppl2',
       '  oa_duct           1     4     sup_fan           1    %.5f     0.00        #  1' % r,
       '  ret_duct          1     4     sup_fan           1    %.5f     1.00        #  2' % (1 - r),
       '  ret_fan           1     3     ret_duct          1    1.000                 #  3',
       '  mix_box           1     3     oa_duct           1    1.000                 #  4',
       '  mix_box           1     3     ret_fan           1    1.000                 #  5',
       '  heat_coil         1     3     mix_box           1    1.000                 #  6',
       '  cool_coil         1     3     heat_coil         1    1.000                 #  7',
       '  sup_fan           1     3     cool_coil         1    1.000                 #  8',
       '  sup_duct          1     3     sup_fan           1    1.000                 #  9',
       '# The following is a list of containment temperatures.', '  0          # Total number of containments',
       '# No mass flow network defined.', '    0']
# controls: building law 6 couples sup_duct (8) into zone, extract ret_duct (2);
# plant loop 1: PID flux on heating coil sensing return duct (zone air) temperature;
# plant loop 2: PID flux (cooling) on cooling coil sensing return duct.
ctl = ['ASHRAE 140 %s' % c, '* Building', 'zone coupled to air handler', '   1  # No. of functions',
       '* Control function    1', '# senses dry bulb temperature in zone.', '    1    0    0    0  # sensor data',
       '# actuates the air point in zone.', '    1    0    0  # actuator data', '    1  # all daytypes',
       '    1  365  # valid', '     1  # No. of periods in day', '    0    6   0.000  # ctl type, law (flux zone/plant), start @',
       '      7.  # No. of data items', '  8.000 1.000 1.000 99999.000 99999.000 2.000 1.000', '# Function:Zone links', ' 1',
       ]
ctl_unused = [
       '* Control loops    1', '# senses cool_coil (heating coil outlet)', '   -1    6    1    0    0  # sensor', '# heat_coil', '   -1    5    1    0  # actuator',
       '    1  # all daytypes', '    1  365  # valid', '     1  # No. of periods in day',
       '    0    1   0.000  # ctl type, law (PID flux), start @', '      8.  # No. of data items',
       '  1.00000 30000.00000 0.00000 %.5f 4.00000 1.00000 300.00000 0.00000' % P['hsp'],
       '* Control loops    2', '# senses sup_fan (cooling coil outlet + fan)', '   -1    7    1    0    0  # sensor', '# cool_coil', '   -1    6    1    0  # actuator',
       '    1  # all daytypes', '    1  365  # valid', '     1  # No. of periods in day',
       '    0    1   0.000  # ctl type, law (PID flux), start @', '      8.  # No. of data items',
       '  -1.00000 30000.00000 0.00000 %.5f 4.00000 1.00000 300.00000 0.00000' % P['csp']]
cfg = """*configuration 4.2
*date Tue Dec 15 12:00:00 2026
*base_name %s
*indx    3
*zonpth ./
*netpth ./
*ctlpth ./
*mscpth ./
*radpth ./
*imgpth ./
*docpth ./
*dbspth ../dbs
*tmppth ./
*stdmat material.db4.a
*stdcfcdb CFClayers.db1.a
*stdmlc multicon.db5
*stdopt optics.db2
*stdprs pressc.db1
*stdevn profiles.db2.a
*clm ../dbs/%s.climate
*stdmscldb mscomp.db1
*stdmould mould.db1
*stdpdb plantc.db1
*stdsbem SBEM.db1
*stdpredef predefined.db1
*year 1999
*latlong  25.800   -5.270
*site       6   0.200
*sitealt    0.0
*surf_heat_transfer     1    1
*ctl %s.ctl
*slr_half_hr  0
*sps    1   2  30   2   4   0
*set    2  30   2   4   0   1   1   3   1  ss
*sblr ./%s.res
*splr ./%s.plr
*building  ASHRAE 140 %s
*zones    1
*zon   1
*opr zone.opr
*geo zone.geo
*con zone.con
#
# ---- building topology ----
*cnn zone.cnn
*flow none
*plant
%s.pln
""" % (c, P['wx'], c, c, c, c, c)
XML = '''<?xml version="1.0" encoding="UTF-8"?>
<configuration>
  <hierarchy>tree</hierarchy>
  <time_step_averaging>false</time_step_averaging>
  <enable_xml_wildcards>true</enable_xml_wildcards>
  <output_dictionary>false</output_dictionary>
  <dump_all_data>false</dump_all_data>
  <report_startup_period_data>false</report_startup_period_data>
  <save_to_disk every="1">true</save_to_disk>
  <step_variable>plant/*</step_variable>
</configuration>
'''
open(os.path.join(d, 'input.xml'), 'w').write(XML)
for n, t in (('zone.geo', geo), ('zone.con', '\n'.join(con) + '\n'), ('zone.cnn', cnn), ('zone.opr', opr),
             (c + '.pln', '\n'.join(pl) + '\n'), (c + '.ctl', '\n'.join(ctl) + '\n'), (c + '.cfg', cfg)):
    open(os.path.join(d, n), 'w').write(t)
print('wrote', d)
