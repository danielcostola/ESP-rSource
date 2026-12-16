#!/usr/bin/env python3
"""ae_solve.py <case dir> <coil> <target zone T> [q0 q1] : steady-state AE case.
Sets the fixed flux of <coil> (heat_coil or cool_coil) in <case>.pln and iterates
(secant) until the zone air (ret_duct node) reaches the target. Prints final states."""
import csv, os, re, subprocess, sys
d, coil, tz = sys.argv[1], sys.argv[2], float(sys.argv[3])
q = [float(sys.argv[4]), float(sys.argv[5])] if len(sys.argv) > 5 else [2000., 8000.]
c = [f[:-4] for f in os.listdir(d) if f.endswith('.cfg')][0]
def run(flux):
    p = os.path.join(d, c + '.pln'); s = open(p).read()
    s = re.sub(r'(  %s\s+\d+\n\s+1\s+# control variables\n)\s+\S+' % coil, r'\g<1>   %.4f' % flux, s)
    open(p, 'w').write(s)
    subprocess.run(['bps', '-file', c + '.cfg', '-mode', 'text', '-p', 'ss', 'silent'], cwd=d, stdin=subprocess.DEVNULL, capture_output=True, timeout=900)
    r = list(csv.reader(open(os.path.join(d, 'out.csv')))); h = [x.strip() for x in r[0]]
    rows = [x for x in r[1:] if len(x) >= len(h) - 1 and x[0].strip()][-360:]   # last 12 h (2-min steps)
    last = {k: '%.8g' % (sum(float(x[i]) for x in rows) / len(rows)) for i, k in enumerate(h) if k}
    return float(last['plant:ret duct:node 1:temperature (oC)']), last
t = [run(q[0])[0], run(q[1])[0]]
for it in range(12):
    if abs(t[-1] - tz) < 0.0005: break
    qn = q[-1] + (tz - t[-1]) * (q[-1] - q[-2]) / (t[-1] - t[-2])
    q.append(qn); t.append(run(qn)[0])
T, last = run(q[-1])
print('%s %s flux %.2f W -> zone %.4f C (%d runs)' % (c, coil, q[-1], T, len(q) + 1))
for k, v in last.items():
    if 'node 1:temperature' in k or ('node 1:air flow' in k and 'connection' not in k) or ('node 1:moisture flow' in k and 'connection' not in k): print('  %-48s %s' % (k[6:], v))
