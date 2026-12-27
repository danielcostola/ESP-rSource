# ASHRAE 140-2023 reporting package

Results of ESP-r 13.3.18 (development branch, commit 06749a84), 27 Dec 2026, in the
format required by Normative Annex A2: the four ASHRAE output forms and one modelling
notes file per test section.

| Tests | Form | Notes | Models | Ranges passed (needed) |
|---|---|---|---|---|
| Fabric, low mass | Std140_TF_Output.xlsx | S140outNotes_7.txt | ../ASHRAE140_fabric | 34 of 34 (30) |
| Fabric, high mass | same | same | same | 27 of 28 (25) |
| Cooling equipment, CE300-CE440 | Std140_CE_b_Output.xls | S140outNotes_9B.txt | ../ASHRAE140_equipment | 14 of 14 (12) |
| Heating equipment, HE210-HE230 | Std140_HE_Output.xls | S140outNotes_10.txt | ../ASHRAE140_equipment | 6 of 6 (5) |
| Air-side equipment, 15 cases | Std140_AE_Output.xlsx | S140outNotes_11.txt | ../ASHRAE140_airside | 54 of 54 (48) |

Ranges: Annex A3 with Addenda a (hourly curves) and c (narrower ranges); every
comparison is in acceptance_ranges.txt. The range outside is 900-910 annual heating
(-0.48 MWh; Addendum c range -0.40 to -0.17). Cases without an acceptance range were
not run for the equipment sections; they are listed in block E of the notes.

The forms are ASHRAE's own files from the Standard 140-2023 accompanying material,
filled with ESP-r results.

## Run the tests

From prj: self testing > ASHRAE 140-2023. Or, with the ESP-r programs on PATH:

    python3 scripts/run_tests.py all          # or fabric, equipment, airside

It runs the 82 cases on a copy of the models and compares them with the acceptance
ranges, except the hourly curves of Addendum a (113 of 114 results inside). CI runs it
on every pull request into homologation (tester/ci_tests.sh ashrae140).

## Repeat the package

Run the models as described in their README files, then, from this folder
(F, Q, A = run folders of ASHRAE140_fabric, _equipment, _airside):

    scripts/west_window.sh F
    # one folder RES with all <case>.res files of F
    scripts/tf_extract.py F RES tf.json
    scripts/addsky.py F/600/out.csv tf.json
    scripts/ce_extract.py Q ce.json
    scripts/ae_extract.py A ae.json
    scripts/check_ranges.py tf.json ce.json ae.json [text of Addendum a]
    scripts/fill_forms.py BLANK_FORMS . tf.json ce.json ae.json VERSION DATE
    scripts/make_notes.py . VERSION 900-910=VALUE

fill_forms.py needs LibreOffice with python3-uno.
