# CIBSE TM33 tests with ESP-r

TM-33 was withdrawn; supporting files provided only for historical reasons.

Models for the CIBSE TM33 software tests (ESRU, 2006-2009), updated to run with the
current ESP-r (database paths use the `*std...` keywords), and scripts that run them
and compare with the TM33 reference values (as listed in ESRU's 2009 report
"TM33 Tests: ESP-r test results", ESP-r 11.6). Run with the ESP-r programs on PATH.

## Summary (ESP-r 13.3.18, December 2026)

| Test | Subject | Checks | Within tolerance | Result |
|---|---|---|---|---|
| G1A | material properties | 14 | 14 | pass |
| G1B | weather data | 27 (+44 hourly values) | 27 (44 identical) | pass |
| G1C | NCM activities (SBEM.db1) | - | - | data version differs (note 3) |
| G2 | solar position | 12 | 12 | pass |
| G3.1 | U-values | 8 | 8 | pass |
| G3.2 | dynamic conduction | 20 | 20 | pass |
| G4 | solar shading | 42 | 42 | pass |
| G5 | glazing g-values | 10 | 10 | pass |
| G6 | room heat loss | 44 | 44 | pass |
| G7 | annual heating/cooling | 8 | 5 (1 of 4 cases) | fail (note 1) |
| G8 | overheating hours | 27 | 21 | fail (note 1) |
| G9 | air flow network | 40 | 40 | pass |
| G10 | air handling units | 12 | 11 | fail: AHU3 humidifier (note 2) |

Air flow network (G9, the only TM33 test of infiltration and ventilation flows; ASHRAE
140 has none): all 40 flows (10 connections x 4 cases) within tolerance, largest
difference 0.14 L/s (about 1 %), same as ESP-r 11.6 in 2009.

## How to run

From prj: self testing > CIBSE TM33. Or `python3 scripts/tm33_run.py all` (or the names
of the tests), with the ESP-r programs on PATH. The steps of each test are:

| Test | Folder | How |
|---|---|---|
| G1A | G1A | `prj -file test_G1A.cfg -act QA`, `scripts/tm33_g1a.py ../doc/test_G1A.contents` |
| G1B | G1B | `scripts/tm33_g1b.py G1B` |
| G2 | G2 | `scripts/tm33_g2.py G2/cfg` (bps solar trace) |
| G3.1 | G3.1 | `prj -file testG3_1.cfg -act QA`, ISO 6946 lines |
| G3.2 | G3.2 | bps preset default, res zone temperatures |
| G4 | G4 | `ish -act update_silent` per zone, `scripts/tm33_g4.py G4/cfg` |
| G5 | G5 | prj databases > constructions, g-value view |
| G6 | G6 | `scripts/tm33_g6.py G6/cfg` |
| G7 | G7 | `scripts/tm33_g7.py G7/cfg` |
| G8 | G8 | bps preset annual, `scripts/tm33_g8.py G8/cfg` |
| G9 | G9 | bps, res network flow listing (L/s), `scripts/tm33_g9.py <listing>` |
| G10 | G10 | `scripts/tm33_g10.sh G10/cfg` |

## Notes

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

## Weather files

G1B, G7, G8 and G10 use the TM-33 weather data (London, Manchester, Edinburgh test
reference years, London design summer year), included as `TM-33_<location>_deprecated`
(binary in the model dbs folders, ASCII in G1B and weather/). TM-33 was withdrawn;
supporting files provided only for historical reasons. The other tests use clm67 or their
own test weather.
