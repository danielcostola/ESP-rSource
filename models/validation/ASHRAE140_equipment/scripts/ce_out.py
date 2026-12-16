#!/usr/bin/env python3
"""ce_out.py <case dir> [...] : ASHRAE 140 CE300-440 outputs from ESP-r
h3kreports out.csv (4 steps/h) and res (zone T, RH). Prints one line per case:
total, compressor, ODfan, IDfan (kWh); coil total/sens/lat (kWh); COP2 mean;
IDB mean/max/min; humidity ratio mean; RH mean; max hourly total consumption (Wh)."""
import csv, math, os, subprocess, sys
def col(h, key): return [i for i, n in enumerate(h) if key in n][0]
def psat(t): return 611.2 * math.exp(17.62 * t / (243.12 + t))
print('%-5s %8s %8s %7s %7s %8s %8s %8s %6s %6s %6s %6s %8s %6s %7s' % ('case', 'Qtot', 'Qcomp', 'Qodf', 'Qidf', 'QCtot', 'QCsen', 'QClat', 'COP2', 'IDB', 'IDBmx', 'IDBmn', 'W', 'RH', 'PmaxWh'))
for d in sys.argv[1:]:
    c = os.path.basename(d.rstrip('/'))
    rows = list(csv.reader(open(os.path.join(d, 'out.csv'))))
    h = rows[0]; data = [[float(x) for x in r[:len(h) - 1]] for r in rows[1:] if len(r) >= len(h) - 1 and r[0].strip()]
    n = len(data); sph = n // 8760
    ic, iod, iid = col(h, 'energy input:cooling'), col(h, 'outdoor fan power'), col(h, 'circulation fans:fuel use:energy input')
    it, isn, il = col(h, 'cooling:total'), col(h, 'cooling:sensible'), col(h, 'cooling:latent')
    S = lambda i: sum(r[i] for r in data) / sph / 1000.
    qc, qod, qid = S(ic), S(iod), S(iid); qt, qs, ql = S(it), S(isn), S(il)
    hr = [sum(data[k * sph + j][ic] + data[k * sph + j][iid] for j in range(sph)) / sph for k in range(n // sph)]
    # zone T and RH (hourly) from res
    resf = [f for f in os.listdir(d) if f.endswith('.res')][0]
    out = subprocess.run([sys.executable, os.path.join(os.path.dirname(__file__), 'esp_ts.py'), d, resf, '1', '1', '31', '12', '1', '13'],
                         capture_output=True, text=True).stdout
    T, RH = [], []
    for l in out.splitlines():
        f = l.split(',')
        if len(f) == 3 and f[0][0].isdigit(): T.append(float(f[1])); RH.append(float(f[2]))
    W = [0.62198 * r / 100 * psat(t) / (101300 - r / 100 * psat(t)) for t, r in zip(T, RH)]
    print('%-5s %8.0f %8.0f %7.0f %7.0f %8.0f %8.0f %8.0f %6.3f %6.2f %6.2f %6.2f %8.5f %6.1f %7.0f' % (
        c, qc + qid, qc - qod, qod, qid, qt, qs, ql, qt / qc if qc else 0, sum(T) / len(T), max(T), min(T), sum(W) / len(W), sum(RH) / len(RH), max(hr)))
