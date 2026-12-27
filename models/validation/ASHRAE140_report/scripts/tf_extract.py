#!/usr/bin/env python3
"""tf_extract.py <run dir with one folder per case> <results dir> <out.json> [cases]
A case already extracted (<results dir>/<case>.json) is read back, not repeated.
Recover hourly results of the ASHRAE 140 Section 7 cases with res (hourly averages, the
standard's "hourly integrated" values) and derive the quantities of Std140_TF_Output."""
import json, math, os, re, subprocess, sys
run, resd, out = map(os.path.abspath, sys.argv[1:4]); only = sys.argv[4:]
MON = 'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'.split(); DM = [31,28,31,30,31,30,31,31,30,31,30,31]
def date(h):                      # 0-based hour of year -> month, day, hour (1-24)
    d, hr = divmod(h, 24)
    for m, n in enumerate(DM):
        if d < n: return MON[m], d + 1, hr + 1
        d -= n
def hoy(m, d): return (sum(DM[:MON.index(m)]) + d - 1) * 24
def series(case, resf, lines, nm='ts'):
    dat = os.path.join(resd, f'{case}_{nm}.dat'); pif = os.path.join(resd, f'{case}_{nm}.pif')
    for avg in ('4    1', '1    0'):     # 4 steps/h averaged; second form when results are saved hourly
        open(pif, 'w').write('*Performance information file\n1 %s #\nts d\n  4 # style\n*period\n    1    1    0\n   31   12   24\n    %s\n'
            '*filters\n   0  -1   0 X\n*metlist\n%s*slab x\n*glab z1\n*end\n# ---\n' % (dat, avg, ''.join('*data ' + l + '\n' for l in lines)))
        if os.path.exists(dat): os.remove(dat)
        subprocess.run(['res', '-file', resf, '-mode', 'text', '-act', 'recover', 'silent', '-actf', pif], cwd=os.path.join(run, case),
                       stdin=subprocess.DEVNULL, capture_output=True, timeout=600)
        r = [[float(x) for x in l.split(',')] for l in open(dat) if re.match(r'\s*\d+\.\d+,', l)]
        if len(r) in (8759, 8760): break
    assert len(r) in (8759, 8760), (case, len(r))
    v = [None] * 8760
    off = 0.5 if avg[0] == '4' else 1.0          # stamp: mid-hour, or end of hour when saved as hourly averages
    for x in r: v[round((x[0] - 1) * 24 - off)] = x[1:]
    miss = [i for i in range(8760) if v[i] is None]
    assert len(miss) <= 1, (case, miss[:5])
    for i in miss: v[i] = v[i - 1]
    return list(zip(*v)), avg, miss
Z = lambda n, z=1: '%5d    %d    0    0    1   -3    6    2' % (n, z)
SOL = '   38    1    0    1    1 -104    7    2'
INC = lambda s: '   25    1 %4d  -18    1 -104   10    2' % s
R = {}
for c in sorted(d for d in os.listdir(run) if os.path.exists(os.path.join(run, d, d + '.cfg')) and d[-1] != 'W'):
    if only and c not in only: continue
    cj = os.path.join(resd, c + '.json')
    if os.path.exists(cj): R[c] = json.load(open(cj)); continue
    lines = [Z(1), Z(8), Z(9)]
    if c in ('600', '660', '670', '610', '620', '630'): lines.append(SOL)
    if c == '600': lines += [INC(s) for s in (8, 4, 3, 1, 5)]      # roof N E S W
    if c == '960': lines.append(Z(1, 2))                           # sunspace
    resf = os.path.relpath(os.path.join(resd, c + '.res'), os.path.join(run, c))
    s, avg, miss = series(c, resf, lines); T, H, C = s[0], s[1], [-x if x else 0. for x in s[2]]
    e = dict(avg=avg, filled=miss)
    f1, m4, j14 = hoy('Feb', 1), hoy('May', 4), hoy('Jul', 14)
    ext = lambda x: dict(mean=sum(x) / 8760, min=[min(x), *date(x.index(min(x)))], max=[max(x), *date(x.index(max(x)))])
    if c.endswith('FF'):
        e['T'] = ext(T); e['day'] = T[f1:f1+24] if not c.startswith('65') and not c.startswith('95') else T[j14:j14+24]
        if c == '900FF': e['year'] = [round(t, 3) for t in T]
    else:
        e.update(heat=sum(H) / 1000, cool=sum(C) / 1000, ph=[max(H), *date(H.index(max(H)))], pc=[max(C), *date(C.index(max(C)))])
        e['feb1'] = [h - k for h, k in zip(H[f1:f1+24], C[f1:f1+24])]; e['jul14'] = [h - k for h, k in zip(H[j14:j14+24], C[j14:j14+24])]
        if c in ('640', '940'): e['Tfeb1'] = T[f1:f1+24]
        if c in ('600', '900'):
            e['mon'] = []; a = 0
            for n in DM:
                b = a + n * 24; h, k = H[a:b], C[a:b]
                e['mon'].append([sum(h), sum(k), max(h), *date(a + h.index(max(h)))[1:], max(k), *date(a + k.index(max(k)))[1:]]); a = b
        if c == '960': e['T'] = ext(s[3])
    if SOL in lines:
        g = s[3]                       # res gives W per m2 of glass (zone total over both windows, 12 m2)
        if c in ('620', '630'):        # west window (6 m2) only: from the copy with an opaque east window
            g = [2 * x for x in series(c + 'W', os.path.relpath(os.path.join(resd, c + 'W.res'), os.path.join(run, c + 'W')), [SOL])[0][0]]
        e['trans'] = sum(g) / 1000
        e['transday'] = {'feb1': g[f1:f1+24], 'may4': g[m4:m4+24], 'jul14': g[j14:j14+24]}
    if c == '600':
        e['inc'] = [sum(x) / 1000 for x in s[4:9]]; hz, so, we = s[4], s[7], s[8]
        e['incday'] = {k: [x[i:i+24] for x in (hz, so, we)] for k, i in (('may4', m4), ('jul14', j14))}
    R[c] = e; json.dump(e, open(cj, 'w'), indent=0)
    print(c, *('%.3f' % e[k] for k in ('heat', 'cool') if k in e), e.get('ph', ''), e.get('pc', ''), e.get('T', ''), avg, miss, flush=True)
json.dump(R, open(out, 'w'), indent=0)
