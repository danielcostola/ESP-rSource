# CIBSE TM33 tests with ESP-r

Models for the CIBSE TM33 software tests (ESRU, 2006-2009), updated to run with the
current ESP-r (database and weather paths use the `*std...` keywords), and scripts that
run them and compare with the TM33 reference values (as listed in ESRU's 2009 report
"TM33 Tests: ESP-r test results", ESP-r 11.6). Run with the ESP-r programs on PATH.

| Test | Folder | How | Result (Dec 2026) |
|---|---|---|---|
| G1A material properties | G1A | `prj -file test_G1A.cfg -act QA`, `scripts/tm33_g1a.py ../doc/test_G1A.contents` | 14/14 exact |
| G1B weather data | (needs the CIBSE TRY files, see below) | `clm -act bin2asci`, `scripts/tm33_g1b.py` | 27/27, 15 July hours identical |
| G1C NCM activities | none (SBEM.db1) | checked by hand | data version differs (see below) |
| G2 solar position | G2 | `scripts/tm33_g2.py G2/cfg` (bps solar trace) | 12/12 |
| G3.1 U-values | G3.1 | `prj -file testG3_1.cfg -act QA`, ISO 6946 lines | 8/8 within 0.01 |
| G3.2 dynamic conduction | G3.2 | bps preset default, res zone temperatures | 20/20 as 2009, max 0.14 K |
| G4 solar shading | G4 | `ish -act update_silent` per zone, `scripts/tm33_g4.py G4/cfg` | 42/42 within 0.05 |
| G5 glazing g-values | G5 | prj databases > constructions, g-value view | 10/10 as 2009 |
| G6 room heat loss | G6 | `scripts/tm33_g6.py G6/cfg` | 44/44 |
| G7 annual heating/cooling | G7 (needs London_CIBSE.try) | `scripts/tm33_g7.py G7/cfg` | 1/4 (note 1) |
| G8 overheating | G8 (needs London_CIBSE.dsy) | bps preset annual, `scripts/tm33_g8.py G8/cfg` | 21/27 (note 1) |
| G9 air flow network | G9 | bps, res network flow listing (L/s), `scripts/tm33_g9.py <listing>` | 40/40, max 0.14 L/s |
| G10 air handling units | G10 (needs London_CIBSE.try) | `scripts/tm33_g10.sh G10/cfg` | AHU1, AHU2 identical to 2009; AHU3 heating/fans match, humidifier see note 2 |

Notes
1. G7 and G8: ESP-r 11.6 (built from the 2008 sources) gives the same results as today on
   these models; the ESP-r values printed in the 2009 report are not reproduced by them, so
   the difference is in the model used then, not in the program. Glazing type B cooling is
   about 30 % above the reference (G7) and overheating hours about 15-20 % above (G8).
2. G10: the plant component database was renumbered since 2006; the networks now use
   current entries with the same data: mass-flow fan 92 -> 101, air/air heat exchanger
   85 -> 94, flow-divert damper 86 -> 95. AHU1 and AHU2 give exactly the 2009 ESP-r energies
   (AHU1 cooling 12601, heating 5499, fans 1132 kWh; AHU2 11682, 5544, 1698). AHU3: heating
   10799 kWh (ref 10914, -1.1 %), fans 1698; humidifier 11964 kWh against 4083 (2009 4084):
   the humidifier runs at its full supply rate all the time; the humidifier code is unchanged
   since 11.6 and the 2009 plant database for AHU3 is not available, so the cause is open.
3. G1C checks UK NCM data (SBEM.db1), not calculations; the current SBEM.db1 is a newer NCM
   version (e.g. outside air 12 L/s per person, TM33 8). The hourly NCM schedules are not
   distributed with ESP-r.

Weather files: G1B, G7, G8 and G10 use the CIBSE Test Reference Year and Design Summer Year
(London, Manchester, Edinburgh). These are CIBSE data and are not distributed with ESP-r;
copy London_CIBSE.try / London_CIBSE.dsy into G7/dbs, G10/dbs and G8/dbs (and the three .try files
for G1B) from your own CIBSE licence. The other tests use clm67 or their own test weather.
