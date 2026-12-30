#!/usr/bin/env python3
"""he_out.py <case dir> [...] : ASHRAE 140 HE outputs from ESP-r h3kreports out.csv
(any steps/h, Jan 1 - Mar 31) and res (zone T). Load, furnace input (GJ), fuel (m3/s mean),
fan energy both fans (kWh), zone T mean/max/min."""
import csv, os, subprocess, sys
def col(h, key): return [i for i, n in enumerate(h) if key in n][0]
print('%-6s %8s %8s %10s %8s %7s %7s %7s' % ('case', 'Load', 'Input', 'Fuel', 'Fans', 'Tmean', 'Tmax', 'Tmin'))
for d in sys.argv[1:]:
    c = os.path.basename(d.rstrip('/'))
    rows = list(csv.reader(open(os.path.join(d, 'out.csv'))))
    h = rows[0]; data = [[float(x) for x in r[:len(h) - 1]] for r in rows[1:] if len(r) >= len(h) - 1 and r[0].strip()]
    dt = 2160 * 3600. / len(data)
    iin, iout, igas = col(h, 'energy input:heating'), col(h, 'thermal output:heating'), col(h, 'natural gas:amount')
    icf, idf = col(h, 'circulation fans:fuel use:energy input'), col(h, 'furnace:fuel use:electricity:amount')
    GJ = lambda i: sum(r[i] for r in data) * dt / 1e9
    fans = sum(r[icf] * dt / 3.6e6 + r[idf] * dt for r in data)
    gas = sum(r[igas] for r in data) / len(data)
    resf = [f for f in os.listdir(d) if f.endswith('.res')][0]
    out = subprocess.run([sys.executable, os.path.join(os.path.dirname(__file__), 'esp_ts.py'), d, resf, '1', '1', '31', '3', '1'],
                         capture_output=True, text=True, env=dict(os.environ, ESP_AVG='1    0')).stdout
    T = [float(l.split(',')[1]) for l in out.splitlines() if l[:1].isdigit() and len(l.split(',')) == 2]
    print('%-6s %8.3f %8.3f %10.6f %8.1f %7.2f %7.2f %7.2f' % (c, GJ(iout), GJ(iin), gas, fans, sum(T) / len(T), max(T), min(T)))
