#!/usr/bin/env python3
"""addsky.py <out.csv of case 600 with climate/* reporting> <tf.json> : add hourly sky temperature to case 600."""
import csv, json, sys
sys.argv, a = sys.argv[:1], sys.argv[1:]
r = list(csv.reader(open(a[0]))); i = [x.strip() for x in r[0]].index('climate:sky temperature (oC)')
v = [float(x[i]) for x in r[1:] if len(x) > 10]; assert len(v) == 35040
H = [sum(v[4*k:4*k+4]) / 4 for k in range(8760)]
MON = 'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'.split(); DM = [31,28,31,30,31,30,31,31,30,31,30,31]
def date(h):
    d, hr = divmod(h, 24)
    for m, n in enumerate(DM):
        if d < n: return [MON[m], d + 1, hr + 1]
        d -= n
hoy = lambda m, d: (sum(DM[:m]) + d - 1) * 24
J = json.load(open(a[1])); e = J['600']['sky'] = dict(mean=sum(H) / 8760, min=[min(H)] + date(H.index(min(H))), max=[max(H)] + date(H.index(max(H))))
for k, h in (('feb1', hoy(1, 1)), ('may4', hoy(4, 4)), ('jul14', hoy(6, 14))): e[k] = H[h:h+24]
json.dump(J, open(a[1], 'w'), indent=0)
