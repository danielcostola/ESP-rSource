#!/usr/bin/env python3
"""tm33_run.py [test ...|all] [-w work folder] [-o report file]
Run the CIBSE TM33 tests (G1A G1B G2 G3.1 G3.2 G4 G5 G6 G7 G8 G9 G10) with the ESP-r programs on
PATH, on a copy of the models, and compare with the TM33 reference values. Used by prj (self testing
> CIBSE TM33). Prints one line per check and a summary, also written to the report file
(default tm33_report.txt in the work folder).
G1C (NCM data) is not a calculation test and is left out, see README.md."""
import os, re, shutil, subprocess, sys, tempfile
here = os.path.dirname(os.path.abspath(__file__)); src = os.path.dirname(here)
ALL = 'G1A G1B G2 G3.1 G3.2 G4 G5 G6 G7 G8 G9 G10'.split()
NOTE = {'G7': 'glazing B cooling, see README note 1', 'G8': 'see README note 1', 'G10': 'AHU3 humidifier, see README note 2'}
arg = sys.argv[1:]; opt = {'-w': None, '-o': None}
for k in opt:
    if k in arg: i = arg.index(k); opt[k] = os.path.abspath(arg[i + 1]); del arg[i:i + 2]
work = opt['-w']
tests = [t for t in ALL if t in arg] if arg and arg != ['all'] else ALL
made = work is None
work = work or tempfile.mkdtemp(prefix='tm33_'); os.makedirs(work, exist_ok=True)
os.environ.pop('DISPLAY', None)
report = []
def say(s): print(s, flush=True); report.append(s)
def run(cmd, d, keys=None, t=900):
    return subprocess.run(cmd, cwd=d, input=keys if keys is not None else '', capture_output=True, text=True,
                          errors='replace', timeout=t).stdout
def script(name, *a): return run([sys.executable, os.path.join(here, name), *a], work)
def res(d, f, keys): return run(['res', '-file', f, '-mode', 'text'], d, keys)
def bps(d, cfg, preset): run(['bps', '-file', cfg, '-mode', 'text', '-p', preset, 'silent'], d)
def check(name, v, ref, tol):
    ok = v is not None and abs(v - ref) <= tol + 1e-9
    return '%-34s %8s  ref %7.2f  %s' % (name, '--' if v is None else '%.2f' % v, ref, 'PASS' if ok else 'FAIL')
def qa(t, cfg):                                      # prj QA report
    os.makedirs(os.path.join(work, t, 'doc'), exist_ok=True)
    run(['prj', '-file', cfg + '.cfg', '-mode', 'text', '-act', 'QA'], os.path.join(work, t, 'cfg'))
    return os.path.join(work, t, 'doc', cfg + '.contents')

def g1a(d): return script('tm33_g1a.py', qa('G1A', 'test_G1A'))
def g1b(d): return script('tm33_g1b.py', os.path.join(work, 'G1B'))
def g2(d): return script('tm33_g2.py', d)
def g31(d):
    u = [list(map(float, re.findall(r'\d+\.\d+', l.split('=')[1]))) for l in open(qa('G3.1', 'testG3_1'), errors='replace') if 'ISO 6946 U values' in l]
    ref = [('external wall', 0, .49), ('internal wall 1', 3, .35), ('internal wall 2', 3, 1.68), ('floor, heat flow up', 1, .24),
           ('ceiling, heat flow down', 2, .23), ('roof, heat flow up', 1, .44), ('window 1', 0, 2.94), ('window 2', 0, 1.72)]
    return '\n'.join(check(n, u[i][k] if i < len(u) else None, r, .01) for i, (n, k, r) in enumerate(ref))
def g32(d):
    bps(d, 'test_G3_2.cfg', 'default'); out = res(d, 'test_G3_2.res', '\nc\ng\nb\na\n-\n!\n\n-\n-\n-\n-\n')
    rows = [list(map(float, l.split()[1:5])) for l in out.splitlines() if re.match(r'\s*\d\dh\d\d\s', l)]
    REF = [(20.06, 21.26, 23.48, 26.37, 30.0), (25.09, 29.63, 30., 30., 30.), (20., 20.26, 21.67, 24.9, 29.95), (20., 20.06, 20.25, 20.63, 23.17)]
    return '\n'.join(check('test %d, %d h' % (z + 1, h), rows[h * 4][z] if h * 4 < len(rows) else (rows[-1][z] if rows else None), REF[z][i], .5)
                     for z in range(4) for i, h in enumerate((2, 6, 12, 24, 120)))
def g4(d):
    for z in range(1, 7): run(['ish', '-mode', 'text', '-file', 'TM33_g4.cfg', '-zone', 'test_%d' % z, '-act', 'update_silent'], d)
    return script('tm33_g4.py', d)
def g5(d):
    # databases > constructions > # view g-value; the construction (a is UNKNOWN), its TM33 panes, outside first
    sysm = [('b', 'bb', .72), ('c', 'bc', .68), ('d', 'dc', .44), ('e', 'eb', .37), ('f', 'bbb', .64),
            ('g', 'bb', .72), ('h', 'bc', .68), ('i', 'dc', .44), ('j', 'eb', .37), ('k', 'bbb', .64)]
    g = []                                           # one prj run each: the menu takes the g-value key only once
    for c, panes, _ in sysm:
        keys = 'b\ne\na\n#\n%s\n-\n' % c + ''.join('%s\n-\n' % p for p in panes) + '-\n-\n-\n-\n-\n'
        m = re.search(r'G-value is\s*([\d.]+)', run(['prj', '-file', 'G5.cfg', '-mode', 'text'], d, keys)); g.append(float(m.group(1)) if m else None)
    return '\n'.join(check('glazing system %d' % (i + 1), g[i], r, .02) for i, (_, _, r) in enumerate(sysm))
def g6(d): return script('tm33_g6.py', d)
def g7(d): return script('tm33_g7.py', d)
def g8(d): bps(d, 'test_G8ptnhc_lay.cfg', 'annual'); return script('tm33_g8.py', d)
def g9(d):
    bps(d, 'CIBSE_flow.cfg', 'default')
    f = os.path.join(d, 'flows.txt'); open(f, 'w').write(res(d, 'CIBSE_flow.res', '\nc\ni\n\nj\nb\na\n*\n-\n!\n\n-\n-\n-\n-\n'))
    return script('tm33_g9.py', f)
def g10(d):                                          # tolerance 5 % (assumed)
    out = run(['sh', os.path.join(here, 'tm33_g10.sh'), d], work, t=3600).split('AHU')[1:]
    REF = [(5461, 12348, 1132), (5579, 11744, 1698), (10914, 1698, 4083)]
    L = []
    for i, ref in enumerate(REF):
        v = [float(x) for x in re.findall(r'kWhrs\s*=\s*([\d.]+)', out[i])] if i < len(out) else []
        for k, r in enumerate(ref):
            what = ('heating', 'cooling', 'fans') if i < 2 else ('heating', 'fans', 'humidifier')
            L.append(check('AHU%d %s kWh' % (i + 1, what[k]), v[k] if k < len(v) else None, r, .05 * r))
    return '\n'.join(L)

def count(t, out):                                   # checks passed, checks made
    m = {'G6': r'G6: (\d+)/(\d+) values', 'G7': r'(\d+)/(4) cases pass'}.get(t)
    if m: a = re.search(m, out); return (int(a.group(1)), int(a.group(2))) if a else (0, 1)
    p, f = len(re.findall(r'\bPASS\b', out)), len(re.findall(r'\bFAIL\b', out))
    return (p, p + f) if p + f else (0, 1)
rows = []
for t in tests:
    say('== TM33 %s' % t); shutil.copytree(os.path.join(src, t), os.path.join(work, t), dirs_exist_ok=True)
    try: out = globals()[t.lower().replace('.', '')](os.path.join(work, t, 'cfg'))
    except Exception as e: out = 'not completed: %s: %s' % (type(e).__name__, e)
    say(out.rstrip()); rows.append((t, *count(t, out)))
say('\n== CIBSE TM33 summary')
for t, a, b in rows: say('%-5s %3d of %3d checks within tolerance  %s' % (t, a, b, 'PASS' if a == b else 'FAIL' + (' (known: %s)' % NOTE[t] if t in NOTE else '')))
if made: shutil.rmtree(work, ignore_errors=True)
rep = opt['-o'] or (None if made else os.path.join(work, 'tm33_report.txt'))
if rep: open(rep, 'w').write('\n'.join(report) + '\n')
sys.exit(0 if all(a == b or t in NOTE for t, a, b in rows) else 1)
