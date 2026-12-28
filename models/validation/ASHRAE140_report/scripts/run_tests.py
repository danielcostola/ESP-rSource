#!/usr/bin/env python3
"""run_tests.py [fabric] [equipment] [airside] [all] [-w work folder] [-o report] [-j jobs] [-m minimum inside]
Run the ASHRAE 140-2023 cases with the ESP-r programs on PATH, on a copy of the models, and compare
with the acceptance ranges (check_ranges.py). Used by prj (self testing > ASHRAE 140-2023) and by
tester/ci_tests.sh. The report is also written to the
report file (default ashrae140_report.txt in the work folder). Exit status 0 if every group
has the 90 % of results inside the ranges that the standard asks, all cases ran and, with -m, at least
that number of results is inside."""
import json, os, re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
here = os.path.dirname(os.path.abspath(__file__)); src = os.path.dirname(os.path.dirname(here))
arg = sys.argv[1:]; opt = {'-w': None, '-o': None, '-j': str(max(1, os.cpu_count() or 1)), '-m': '0'}
for k in opt:
    if k in arg: i = arg.index(k); opt[k] = arg[i + 1]; del arg[i:i + 2]
SUITES = ('fabric', 'equipment', 'airside')
suites = [s for s in SUITES if s in arg] if arg and 'all' not in arg else list(SUITES)
made = opt['-w'] is None
work = os.path.abspath(opt['-w'] or tempfile.mkdtemp(prefix='ashrae140_')); os.makedirs(work, exist_ok=True)
os.environ.pop('DISPLAY', None)
report = []; bad = []
def say(s): print(s, flush=True); report.append(s)
def run(cmd, d, t=3600): return subprocess.run(cmd, cwd=d, stdin=subprocess.DEVNULL, capture_output=True, text=True, errors='replace', timeout=t)
def folder(s): return os.path.join(work, 'ASHRAE140_' + s)
def script(name, *a): return run([sys.executable, os.path.join(here, name), *a], work)
def case(job):
    s, c = job; d = os.path.join(folder(s), c); cfg = open(os.path.join(d, c + '.cfg'), encoding='latin-1').read()
    m = re.search(r'^\*set\s.*\s(\S+)\s*$', cfg, re.M); preset = m.group(1) if m else 'default'
    try: rc = run(['bps', '-file', c + '.cfg', '-mode', 'text', '-p', preset, 'silent'], d).returncode
    except subprocess.TimeoutExpired: rc = 'timeout'
    why = '' if rc == 0 else 'bps exit %s' % rc
    if s == 'fabric' and not why:                    # results recovered case by case: the files are large
        r = os.path.join(work, 'res'); f = os.path.join(d, c + '.res')
        if os.path.exists(f): os.replace(f, os.path.join(r, c + '.res'))
        if not c.endswith('W'):
            e = script('tf_extract.py', folder(s), r, os.path.join(r, c + '.one'), c)
            if e.returncode: why = 'no results: ' + (e.stderr.strip().splitlines() or [''])[-1][:90]
            os.path.exists(os.path.join(r, c + '.res')) and os.remove(os.path.join(r, c + '.res'))
    print('  %-9s %s' % (c, why or 'done'), flush=True)
    if why: bad.append('%s: %s' % (c, why))
def cases(s): return sorted(x for x in os.listdir(folder(s)) if os.path.exists(os.path.join(folder(s), x, x + '.cfg')))
say('ASHRAE 140-2023: ' + ', '.join(suites))
os.makedirs(os.path.join(work, 'res'), exist_ok=True)
for s in suites:
    shutil.copytree(os.path.join(src, 'ASHRAE140_' + s), folder(s), dirs_exist_ok=True); db = os.path.join(folder(s), 'dbs')
    for a in sorted(os.listdir(db)):
        if a.endswith('.climate.a'): run(['clm', '-mode', 'text', '-file', a[:-2], '-act', 'asci2bin', 'silent', a], db)
with ThreadPoolExecutor(int(opt['-j'])) as ex:
    if 'fabric' in suites:                           # copies with an opaque east window, used by 620 and 630
        for c in ('620', '630'):
            d = os.path.join(folder('fabric'), c + 'W'); shutil.copytree(os.path.join(folder('fabric'), c), d, dirs_exist_ok=True)
            os.replace(os.path.join(d, c + '.cfg'), os.path.join(d, c + 'W.cfg'))
            for f, a, b in ((c + 'W.cfg', r'^\*sblr .*$', '*sblr ./%sW.res' % c), ('zones/%s.tmc' % c, r'^0,0,0,0,0,0,1,1$', '0,0,0,0,0,0,1,0')):
                p = os.path.join(d, f); t = open(p, encoding='latin-1').read(); open(p, 'w', encoding='latin-1').write(re.sub(a, b, t, flags=re.M))
        list(ex.map(case, [('fabric', '620W'), ('fabric', '630W')]))
    # longest cases first
    list(ex.map(case, [(s, c) for s in ('equipment', 'airside', 'fabric') if s in suites for c in cases(s) if c[-1] != 'W']))
files = []
for s, x, name in (('fabric', None, 'tf.json'), ('equipment', 'ce_extract.py', 'ce.json'), ('airside', 'ae_extract.py', 'ae.json')):
    f = os.path.join(work, name); files.append(f if s in suites else '-')
    if s not in suites: continue
    if x:
        e = script(x, folder(s), f)
        if e.returncode: bad.append('%s results: %s' % (s, (e.stderr.strip().splitlines() or [''])[-1][:120]))
    else:
        r = os.path.join(work, 'res'); json.dump({j[:-5]: json.load(open(os.path.join(r, j))) for j in os.listdir(r) if j.endswith('.json')}, open(f, 'w'))
e = script('check_ranges.py', *files); say(e.stdout.rstrip())
if e.returncode: bad.append('comparison: ' + (e.stderr.strip().splitlines() or [''])[-1][:120])
out = e.stdout; tot = re.findall(r'(\d+)/(\d+) \(needed \d+\)\s+(PASS|FAIL)', out)
inside = sum(int(t[0]) for t in tot); n = sum(int(t[1]) for t in tot)
ok = not bad and bool(tot) and all(t[2] == 'PASS' for t in tot) and inside >= int(opt['-m'])
for b in bad: say('FAIL ' + b)
say('%s ASHRAE 140-2023: %d of %d results inside range%s' % ('PASS' if ok else 'FAIL', inside, n, ' (minimum %s)' % opt['-m'] if opt['-m'] != '0' else ''))
if made: shutil.rmtree(work, ignore_errors=True)
rep = opt['-o'] or (None if made else os.path.join(work, 'ashrae140_report.txt'))
if rep: open(rep, 'w').write('\n'.join(report) + '\n')
sys.exit(0 if ok else 1)
