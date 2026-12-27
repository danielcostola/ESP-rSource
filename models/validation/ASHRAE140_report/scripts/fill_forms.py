#!/usr/bin/env python3
"""fill_forms.py <dir with blank Std140_*_Output files> <out dir> <tf.json> <ce.json> <ae.json> <version> <date> [TF|CE|HE|AE ...]
Write the ESP-r results into the ASHRAE 140-2023 output forms with LibreOffice (python3-uno).
Only the data-entry cells named in each form are written."""
import json, os, subprocess, sys, time, uno
from com.sun.star.beans import PropertyValue
tpl, out, tf, ce, ae = map(os.path.abspath, sys.argv[1:6]); VER, DATE = sys.argv[6:8]
TF, CE, AE = (json.load(open(f)) for f in (tf, ce, ae))
port = 'pipe,name=a140forms'
P = subprocess.Popen(['soffice', '--headless', '--norestore', '--accept=%s;urp;' % port, '-env:UserInstallation=file:///tmp/a140forms_lo'], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
loc = uno.getComponentContext(); res = loc.ServiceManager.createInstanceWithContext('com.sun.star.bridge.UnoUrlResolver', loc)
for _ in range(60):
    try: ctx = res.resolve('uno:%s;urp;StarOffice.ComponentContext' % port); break
    except Exception: time.sleep(0.5)
desk = ctx.ServiceManager.createInstanceWithContext('com.sun.star.frame.Desktop', ctx)
prop = lambda n, v: PropertyValue(Name=n, Value=v)
N = 0
def col(c):
    n = 0
    for x in c: n = n * 26 + ord(x) - 64
    return n - 1
def put(sh, c, row, vals, nd=None):            # vals along the row from column letter c
    global N
    for i, v in enumerate(vals):
        if v is None or v == '': continue
        cell = sh.getCellByPosition(col(c) + i, row - 1); N += 1
        if isinstance(v, str): cell.String = v
        else: cell.Value = round(v, nd) if nd is not None and isinstance(v, float) else v
def book(name, fn):
    global N
    N = 0; d = desk.loadComponentFromURL('file://' + os.path.join(tpl, name).replace(' ', '%20'), '_blank', 0, (prop('Hidden', True),))
    prot = [s for s in (d.Sheets.getByIndex(i) for i in range(d.Sheets.Count)) if s.isProtected()]
    for s in prot: s.unprotect('')
    d.enableAutomaticCalculation(False); d.addActionLock(); fn(d)
    d.removeActionLock(); d.enableAutomaticCalculation(True); d.calculateAll()
    for s in prot: s.protect('')
    d.storeToURL('file://' + os.path.join(out, name), (prop('FilterName', 'Calc MS Excel 2007 XML' if name.endswith('x') else 'MS Excel 97'),))
    d.close(True); print(name, N, 'cells')
def rowof(sh, c, text, a, b):                  # find the row by its label: the form's order is not assumed
    for r in range(a, b + 1):
        if sh.getCellByPosition(col(c), r - 1).String.strip() == text: return r
    raise KeyError((text, a, b))
def f_tf(d):
    s = d.Sheets.getByName('A')
    for r, v in zip((61, 62, 63), ('ESP-r', VER, DATE)): put(s, 'C', r, [v])
    for c, e in TF.items():
        if 'heat' in e:
            r = rowof(s, 'B', c, 70, 115); put(s, 'C', r, [e['heat'], e['cool']], 3)
            put(s, 'E', r, e['ph'] if e['ph'][0] > 0 else [0.], 3); put(s, 'I', r, e['pc'] if e['pc'][0] > 0 else [0.], 3)
        if 'T' in e:
            r = rowof(s, 'B', c, 130, 136); put(s, 'C', r, [e['T']['mean']] + e['T']['min'] + e['T']['max'], 2)
    for r, v in zip(range(155, 160), TF['600']['inc']): put(s, 'C', r, [v], 1)
    for r, c in ((163, '600'), (164, '660'), (165, '670'), (166, '620'), (170, '610'), (171, '630')): put(s, 'C', r, [TF[c]['trans']], 1)
    k = TF['600']['sky']; put(s, 'C', 178, [k['mean']] + k['min'] + k['max'], 2)
    for m in range(12): put(s, 'C', 190 + m, TF['600']['mon'][m] + TF['900']['mon'][m], 3)
    i = TF['600']['incday']; cols = i['may4'] + i['jul14'] + [k['feb1'], k['may4'], k['jul14']]
    for day in ('feb1', 'may4', 'jul14'): cols += [TF[c]['transday'][day] for c in ('600', '660', '670')]
    for h in range(24): put(s, 'C', 230 + h, [c[h] for c in cols], 2)
    a = '600 640 660 670 680 685 695 900 940 980 985 995'.split(); b = '600 660 670 680 685 695 900 980 985 995'.split()
    cols = [TF[c]['feb1'] for c in a] + [TF[c]['jul14'] for c in b] + [TF['640']['Tfeb1'], TF['940']['Tfeb1']]
    for h in range(24): put(s, 'C', 262 + h, [c[h] for c in cols], 3)
    for h in range(24): put(s, 'C', 294 + h, [TF[c]['day'][h] for c in '600FF 900FF 650FF 950FF 680FF 980FF'.split()], 2)
    t = d.Sheets.getByName('TMPBIN')
    t.getCellRangeByName('E11:E8770').setDataArray(tuple((round(v, 2),) for v in TF['900FF']['year']))
MN = 'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'.split()
def f_ce(d):
    import datetime
    s = d.Sheets.getByIndex(0)
    dt = lambda e, nd: [round(e[0], nd), float((datetime.date(1999, MN.index(e[1]) + 1, e[2]) - datetime.date(1899, 12, 30)).days), e[3]]
    fmt = d.NumberFormats; loc_ = uno.createUnoStruct('com.sun.star.lang.Locale', 'en', 'GB', ''); key = fmt.queryKey('DD-MMM', loc_, False)
    if key < 0: key = fmt.addNew('DD-MMM', loc_)
    def ex(c, r, L):
        for j, (e, nd) in enumerate(L):
            put(s, c, r, [None] * 3 * j + dt(e, nd)); s.getCellByPosition(col(c) + 3 * j + 1, r - 1).NumberFormat = key
    for c, e in CE.items():
        if c[0] != 'C': continue
        r = rowof(s, 'A', c, 62, 82); put(s, 'B', r, e['sums'], 0); put(s, 'I', r, e['means'][:1], 3); put(s, 'J', r, e['means'][1:2], 2); put(s, 'K', r, e['means'][2:3], 5); put(s, 'L', r, e['means'][3:], 1)
        r = rowof(s, 'P', c, 62, 81); ex('Q', r, [(x, 0) for x in e['mx']])
        r = rowof(s, 'P', c, 89, 108); ex('Q', r, [(e['cop'][0], 3), (e['cop'][1], 3), (e['idb'][0], 2), (e['idb'][1], 2), (e['w'][0], 5), (e['w'][1], 5), (e['rh'][0], 1), (e['rh'][1], 1)])
    e = CE['CE300']; put(s, 'M', 62, [round(e['out'][0], 2), round(e['out'][1], 5)]); ex('AC', 62, [(e['mxout'][0], 2), (e['mxout'][1], 5)])
    for h, v in enumerate(e['jun28']):
        put(s, 'B', 89 + h, [x if x == '' else round(x, n) for x, n in zip(v, (0, 0, 0, 0, 0, 5, 3, 2, 2, 2, 5))])
def f_he(d):
    s = d.Sheets.getByIndex(0); T = [(16, 'load', 4), (32, 'input', 4), (48, 'fuel', 7), (64, 'fans', 1), (75, 0, 2), (83, 1, 2), (91, 2, 2)]
    for r0, q, nd in T:
        put(s, 'B', r0 + 1, ['ESP-r ' + VER]); put(s, 'B', r0 + 2, ['United Kingdom'])
        for c in ('HE210', 'HE220', 'HE230'):
            r = rowof(s, 'A', 'CASE ' + c, r0 + 4, r0 + 15); put(s, 'B', r, [CE[c]['T'][q] if isinstance(q, int) else CE[c][q]], nd)
def f_ae(d):
    s = d.Sheets.getByName('A')
    for r, v in zip((50, 51, 52), ('ESP-r', VER, DATE)): put(s, 'C', r, [v])
    for c, e in AE.items():
        two = c[2] != '2'; r0 = {'2': 89, '3': 137, '4': 185}[c[2]]; r = rowof(s, 'B', c, r0, r0 + 6); hot = c.endswith('01')
        z = lambda q, l: [q if hot else 0., 0. if hot else q, l]; p0 = lambda x: abs(round(x, 3))
        rh = min(100., e['rhcco'])
        if two: v = z(2.931 if hot else 1.4654, .5861) + z(2.3446, .8792) + [p0(e['heat']), p0(e['sen']), p0(e['lat']), p0(e['tot']), rh, p0(e['reheat1']), p0(e['reheat2'])]
        else: v = z(2.931 if hot else 1.465, .5861) + [p0(e['heat']), p0(e['sen']), p0(e['lat']), p0(e['tot']), rh]
        put(s, 'C', r, v, 3)
        q = rowof(s, 'Q', c, r0, r0 + 34)
        L = 'oa ma pco cco sa z1s z2s z1 z2 rfi rfo'.split() if two else 'oa ma hco cco sa z1 rfi rfo'.split()
        for j, l in enumerate(L):
            if l in ('rfi', 'rfo') and c in ECON: continue        # not represented in the model (see modelling notes)
            for k, nd in enumerate((2, 3, 1, 2, 4)):
                if k == 4 and l in ('z1', 'z2'): continue
                put(s, 'S', q + k, [None] * j + [e['st'][l][k]], nd)
ECON = ('AE226', 'AE245', 'AE326', 'AE345', 'AE401', 'AE426', 'AE445')
try:
    for n, f in (('Std140_TF_Output.xlsx', f_tf), ('Std140_CE_b_Output.xls', f_ce), ('Std140_HE_Output.xls', f_he), ('Std140_AE_Output.xlsx', f_ae)):
        if not sys.argv[8:] or any('_%s_' % x in n for x in sys.argv[8:]): book(n, f)
finally:
    try: desk.terminate()
    except Exception: pass
    P.wait(20)
