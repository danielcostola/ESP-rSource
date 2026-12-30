#!/usr/bin/env python3
"""ae2_model.py <outdir> <case> key=value... : two-zone ASHRAE 140 air-side case
(CV/VAV terminal reheat). Adiabatic zones with fixed gains; plant: oa duct, return
ducts from zones 1/2, return junction, return fan (fixed heat), mixing box, preheat
coil, cooling coil, supply fan, reheat coils 1/2 -> zones (law 6). All coil duties
fixed (set by ae2_solve.py). Flow ratios relative to supply fan mass flow."""
import os, sys
out, c = sys.argv[1], sys.argv[2]
P = dict(wx='AE101', qs1=-2931.0, ql1=586.1, qs2=-2344.6, ql2=879.2, roa=0.37, f1=0.4615, f2=0.5385,
         r1=0.31, r2=0.32, vsup=0.61353, fs=436.5, fr=150.0, qp=0.0, qc=0.0, qh1=0.0, qh2=0.0)
for kv in sys.argv[3:]:
    k, v = kv.split('='); P[k] = v if k == 'wx' else float(v)
d = os.path.join(out, c); os.makedirs(d, exist_ok=True)
def geo(z):
    return ("*Geometry 1.1,GEN,zone%d # tag version, format, zone name\n*date Wed Dec 16 12:00:00 2026\nadiabatic zone\n" % z +
            ''.join('*vertex,%s  # %d\n' % (v, i + 1) for i, v in enumerate(
                ['0.0,0.0,0.0', '8.0,0.0,0.0', '8.0,6.0,0.0', '0.0,6.0,0.0', '0.0,0.0,2.7', '8.0,0.0,2.7', '8.0,6.0,2.7', '0.0,6.0,2.7'])) +
            "*edges,4,1,2,6,5\n*edges,4,2,3,7,6\n*edges,4,3,4,8,7\n*edges,4,4,1,5,8\n*edges,4,5,6,7,8\n*edges,4,1,4,3,2\n" +
            ''.join('*surf,S%d,%s,-,-,-,adiab,OPAQUE,ADIABATIC,0,0  #   %d\n' % (i, 'VERT' if i < 5 else ('CEIL' if i == 5 else 'FLOR'), i) for i in range(1, 7)) +
            "*insol,3,0,0,0\n*shad_calc,none\n*insol_calc,none\n*base_list,1,6,    48.00 0\n")
con = ["# thermophysical properties"] + ['     1,     0  #  %d' % i for i in range(1, 7)] + ["# k rho cp t"]
con += ['     0.04000,      12.0,     840.0,  0.1000,   0,   0.00, 0.00000, 0.00000  #  %d   1' % i for i in range(1, 7)]
con += ["# e in", ' ' + ','.join(['0.90'] * 6), "# e out", ' ' + ','.join(['0.90'] * 6), "# a in", ' ' + ','.join(['0.60'] * 6), "# a out", ' ' + ','.join(['0.60'] * 6)]
cnn = "*connections\n*Date Wed Dec 16 12:00:00 2026\n     12   # number of connections\n" + \
      ''.join('   %d   %d   5   0   0  #  adiabatic\n' % (z, i) for z in (1, 2) for i in range(1, 7))
def opr(qs, ql):
    g = '   3,   0,  24, %9.1f, %8.1f,  0.000,  1.000' % (qs, ql)
    return ("*Operations 2.0\n*date Wed Dec 16 12:00:00 2026\n# operations\nfixed zone loads\n   0     0.000     0.000     0.000\n" +
            "     1\n   0, 24,    0.000    0.000    0    0.000\n" * 3 + ("     1\n%s\n" % g) * 3 + "# Labels for gains\n Occupt       Lights       Equipt\n")
def comp(i, name, code, desc, ctl, data):
    L = ['#-> %3d, %s' % (i, desc), '  %-14s %3d' % (name, code), '    %d        # control variables' % len(ctl)]
    return L + ['   %.4f' % v for v in ctl] + ['    %d' % len(data)] + ['    %12.5f' % v for v in data]
duct = [1.0, 500., 0.0, 0.3, 1.0, 0.07]; m3 = [2.0, 500., 0.0]
HC, CC = 'air heating coil; 1 node model ; flux control', 'air cooling coil; 1 node model ; flux control'
C = [('oa_duct', 6, 'air duct; 1 node model', [], duct), ('ret_duct1', 6, 'air duct; 1 node model', [], duct),
     ('ret_duct2', 6, 'air duct; 1 node model', [], duct), ('ret_junc', 1, 'air mixing box or converging junction; 1 node model', [], m3),
     ('ret_fan', 5, HC, [P['fr']], m3), ('mix_box', 1, 'air mixing box or converging junction; 1 node model', [], m3),
     ('preheat', 5, HC, [P['qp']], m3), ('cool_coil', 4, CC, [P['qc']], m3),
     ('sup_fan', 3, 'centrifugal fan, 1 node model ; flow control', [P['vsup']], [2.0, 500., 0.0, P['fs'], 0.61353, 0.7]),
     ('reheat1', 5, HC, [P['qh1']], m3), ('reheat2', 5, HC, [P['qh2']], m3)]
pl = ['ESP-r plant file version 2 written on: Wed Dec 16 12:00:00 2026', '# Project title:', 'ASHRAE 140 %s' % c,
      '# Total no. of specified components and simulation type', '   %d    3' % len(C)]
for i, x in enumerate(C): pl += comp(i + 1, *x)
cn = [('oa_duct', 4, 'sup_fan', P['roa'], '0.00'), ('ret_duct1', 4, 'sup_fan', P['r1'], '1.00'), ('ret_duct2', 4, 'sup_fan', P['r2'], '2.00'),
      ('ret_junc', 3, 'ret_duct1', 1.0, ''), ('ret_junc', 3, 'ret_duct2', 1.0, ''), ('ret_fan', 3, 'ret_junc', 1.0, ''),
      ('mix_box', 3, 'oa_duct', 1.0, ''), ('mix_box', 3, 'ret_fan', 1.0, ''), ('preheat', 3, 'mix_box', 1.0, ''),
      ('cool_coil', 3, 'preheat', 1.0, ''), ('sup_fan', 3, 'cool_coil', 1.0, ''),
      ('reheat1', 3, 'sup_fan', P['f1'], ''), ('reheat2', 3, 'sup_fan', P['f2'], '')]
pl += ['# The following is a list of component connections.', ' %d          # Total number of connections' % len(cn),
       '# receiving       node  conncn sending          node  diversion  suppl1   suppl2']
pl += ['  %-14s    1     %d     %-14s    1    %.5f     %s' % (a, t, b, r, s) for a, t, b, r, s in cn]
pl += ['# The following is a list of containment temperatures.', '  0          # Total number of containments', '# No mass flow network defined.', '    0']
def fn(i, z, sup, ext):
    return ['* Control function    %d' % i, '    %d    0    0    0  # sensor data' % z, '    %d    0    0  # actuator data' % z, '    1  # all daytypes',
            '    1  365  # valid', '     1  # No. of periods in day', '    0    6   0.000  # ctl type, law (flux zone/plant), start @',
            '      7.  # No. of data items', '  %d.000 1.000 1.000 99999.000 99999.000 %d.000 1.000' % (sup, ext)]
ctl = ['ASHRAE 140 %s' % c, '* Building', 'zones coupled to air handler', '   2  # No. of functions'] + fn(1, 1, 10, 2) + fn(2, 2, 11, 3) + \
      ['# Function:Zone links', ' 1,2']
cfg = """*configuration 4.2
*date Wed Dec 16 12:00:00 2026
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
*zones    2
*zon   1
*opr zone1.opr
*geo zone1.geo
*con zone.con
*zon   2
*opr zone2.opr
*geo zone2.geo
*con zone.con
#
# ---- building topology ----
*cnn zone.cnn
*flow none
*plant
%s.pln
""" % (c, P['wx'], c, c, c, c, c)
XML = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'ae_model.py')).read().split("XML = '''")[1].split("'''")[0]
for n, t in (('zone1.geo', geo(1)), ('zone2.geo', geo(2)), ('zone.con', '\n'.join(con) + '\n'), ('zone.cnn', cnn),
             ('zone1.opr', opr(P['qs1'], P['ql1'])), ('zone2.opr', opr(P['qs2'], P['ql2'])), (c + '.pln', '\n'.join(pl) + '\n'),
             (c + '.ctl', '\n'.join(ctl) + '\n'), (c + '.cfg', cfg), ('input.xml', XML)):
    open(os.path.join(d, n), 'w').write(t)
