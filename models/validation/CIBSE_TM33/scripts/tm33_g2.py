#!/usr/bin/env python3
"""tm33_g2.py <G2 cfg folder>: CIBSE TM33 G2 solar position. Runs bps with the solar radiation trace
(as the 2009 report) for each location/date cfg and compares azimuth/altitude at the report times
with the TM33 references (tolerance +/-1.5 deg assumed) and the 2009 ESP-r 11.6 values."""
import subprocess, sys, re, os, datetime
d = sys.argv[1]; BPS = os.environ.get('BPS', 'bps')
DATES = {'dec22': (22, 12, 12), 'feb27': (27, 2, 15), 'jun21': (21, 6, 12), 'oct20': (20, 10, 10)}
REF = {  # (city, date): (az ref, az 2009, alt ref, alt 2009)
 ('london', 'dec22'): (180.0, 179.8, 15.1, 15.1), ('man', 'dec22'): (178.3, 178.1, 13.3, 13.3), ('edin', 'dec22'): (177.3, 177.1, 10.6, 10.6),
 ('london', 'feb27'): (224.1, 224.4, 20.4, 20.7), ('man', 'feb27'): (221.9, 222.2, 19.9, 20.1), ('edin', 'feb27'): (220.2, 220.5, 18.3, 18.5),
 ('london', 'jun21'): (178.4, 178.3, 62.0, 62.0), ('man', 'jun21'): (175.2, 175.0, 60.1, 60.1), ('edin', 'jun21'): (173.7, 173.5, 57.4, 57.4),
 ('london', 'oct20'): (151.1, 151.2, 24.4, 23.9), ('man', 'oct20'): (149.6, 149.7, 22.3, 21.8), ('edin', 'oct20'): (149.1, 149.1, 19.7, 19.1)}
TOL = 1.5
npass = 0
for (city, dt), (azr, az9, alr, al9) in REF.items():
    day, mon, hr = DATES[dt]
    cfg = 'bld_simple_%s_%s.cfg' % (city, dt)
    tr = 'tr_%s_%s.txt' % (city, dt)
    if os.path.exists(os.path.join(d, tr)): os.remove(os.path.join(d, tr))
    keys = '\nt\na\n-\ny\nl\n-\n1\n48\nb\n%s\nc\ng2t.res\n%d %d\n%d %d\n1\n1\ns\ny\ny\n\n\n\n\n-\n-\n-\n-\n' % (tr, day, mon, day, mon)
    subprocess.run([BPS, '-file', cfg, '-mode', 'text'], cwd=d, input=keys, capture_output=True, text=True, timeout=300)
    doy = datetime.date(1967, mon, day).timetuple().tm_yday
    txt = open(os.path.join(d, tr)).read()
    m = re.search(r'Day\s+%d\. Mean time\s+%d\.00 Solar time\s+[\d.]+\s+Altitude =\s+([-\d.]+) Azimuth =\s+([-\d.]+)' % (doy, hr), txt)
    if not m: print(city, dt, 'no trace line'); continue
    al, az = float(m.group(1)), float(m.group(2))
    ok = abs(az - azr) <= TOL and abs(al - alr) <= TOL; npass += ok
    print('%-6s %s %02dh  azimuth %6.1f (ref %6.1f, 2009 %6.1f)  altitude %5.1f (ref %5.1f, 2009 %5.1f)  %s'
          % (city, dt, hr, az, azr, az9, al, alr, al9, 'PASS' if ok else 'FAIL'))
print('%d/12 within +/-%.1f deg' % (npass, TOL))
