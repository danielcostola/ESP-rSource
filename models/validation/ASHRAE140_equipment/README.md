# ASHRAE 140-2023 equipment tests: CE300-CE440, HE210-HE230

ESP-r models of the range cases of the cooling-equipment (CE) and
heating-equipment (HE) test groups, built from the normative specification
(HVAC BESTEST Vol. 2, NREL/TP-550-36754; IEA furnace HVAC BESTEST, Purdy &
Beausoleil-Morrison 2003). Weather: CE300.TM2 and HE210W.WY2 of the
Standard 140 accompanying files, converted with scripts/tm2_to_esp.py and
scripts/wy2_to_esp.py (ASCII in dbs/, binary via clm -act asci2bin).

Run (results to out.csv via input.xml, h3kreports):

    cd CE300; bps -file CE300.cfg -mode text -p annual silent
    cd HE210; bps -file HE210.cfg -mode text -p jan-mar silent
    python3 scripts/ce_out.py CE300 ... CE440 > ce.txt
    python3 scripts/he_out.py HE210 HE220 HE230 > he.txt
    python3 scripts/equip_cmp.py ce.txt he.txt

CE needs the idealized AC unit type 5 (user curves). Curves in the .hvac
files are fitted to the spec performance map (CE300MAP.xls) with
scripts/ce_mapfit.py. CE430/CE440 need the enthalpy-limit fix, CE400-CE440
the economizer minimum outdoor air fix.

Modelling notes (equivalent methods):
- Insulation 1 m k=0.00308 entered as 0.5 m k=0.00154 (same U), rho 10,
  cp 840: lower capacity makes the outer node unstable.
- CE indoor fan heat (1242 W, draw-through, continuous) is a convective
  zone gain: the AC model does not add it to the zone.
- HE: fixed hc (*ihc), 20 W/m2K roof, 0.1 elsewhere; rho/cp 0.1, emissivity
  and absorptivity 0.01 (as the ESP-r/HOT3000 modeller report).

Result (Dec 2026): CE 13/14 range cases (12 needed), HE 6/6 (5 needed).
CE400-CE300 -6367 kWh is below the range (-5783): with integrated
economizer + compressor, outdoor air cooling already in the zone balance
is subtracted again from the compressor load.
