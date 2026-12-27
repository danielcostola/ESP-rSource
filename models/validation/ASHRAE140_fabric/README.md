# ASHRAE 140-2023 thermal fabric tests (Section 7)

ESP-r's own input files (written for Standard 140-2020), as
distributed with 140-2023 (all 52 cases). Differences from that set: the results file
is written in the case folder, the weather file has day lines, and case 600 has an
input.xml that reports the sky temperature.

Convert the weather file once, then run each case (about 5 s):

    cd dbs; clm -mode text -file Denver95.climate -act asci2bin silent Denver95.climate.a
    cd ../600; bps -file 600.cfg -mode text -p default silent

Results and acceptance ranges: ../ASHRAE140_report.
