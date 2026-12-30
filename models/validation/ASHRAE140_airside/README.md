# ASHRAE 140-2023 air-side equipment tests: AE201-AE445

ESP-r models of the 15 cases with range criteria (Addendum c, Tables A3-8..A3-13),
built from the normative specification (ANSI/ASHRAE 140, Section 5.5; public as
140-2014 Addendum a). Steady state, constant weather (AE101/105/106.TM2 of the
Standard 140 files, converted with scripts/tm2_to_esp.py).

Model: adiabatic zone(s) with fixed sensible (negative = heating load) and latent
gains; plant network: outdoor/return ducts (connection type 4), return fan heat,
mixing box, preheat/heating coil, cooling coil (flux control), supply fan, reheat
coils; zones coupled with building control law 6. Fan heat as specified
(supply fan: rated power at 613.53 L/s gives the flow^3 law of the VAV cases).

Coil duties are fixed in the .pln files: they are the steady-state values that hold
the specified setpoints (zone temperatures, preheat 7.22 C, supply 12.78 C), found by
outer iteration (scripts/ae_solve.py, ae_case.py, ae2_solve.py; spec allows setpoint
adjustment per case). ESP-r's plant PID did not control these networks.
Economizer cases (AE226/245/326/345/426/445): 99.9% outdoor air.

Run one case:  cd AE301; bps -file AE301.cfg -mode text -p ss silent
Re-solve:      python3 scripts/ae2_solve.py . AE301   (or scripts/ae_case.py . AE205)
Check:         python3 scripts/ae_cmp.py ae200_results.txt ae300_results.txt ae400_results.txt

Result (Dec 2026): 54/54 range cases (48 needed). Wet-coil cases need the cooling
coil implicit condensation fix (CMP04C).
