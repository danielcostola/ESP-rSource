*CONTROL
*cdoc a mix of ideal controls room_bc is ideal pure covective, roomaltVAV has higher minimal flow.
*building
*zdoc thermostats sense environmental temperature  actuator pure convective. Dummy convective and dummmy at floor heating for hc noticing.
*scope HEATCOOL    
  19                        # number of loops
*loop   1 convective
   -2    0   50    0        # senses a mix of dry bulb 50% and MRT in the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0    1   6.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  18.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  14.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
*loop   2 proportional
    2    0    0    0        # senses dry bulb temperature in room_altVAV.
    2    0    0             # actuates the air point in room_altVAV.
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    5   0.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 60.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 26.00C throttling range 2.00C integral action time 60.0s.
    0    5   6.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 20.000 2.000 1400.000 0.000 24.000 2.000 60.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 20.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 24.00C throttling range 2.00C integral action time 60.0s.
    0    5  18.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 60.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 26.00C throttling range 2.00C integral action time 60.0s.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    5   0.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 60.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 26.00C throttling range 2.00C integral action time 60.0s.
    0    5   7.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 20.000 2.000 1400.000 0.000 24.000 2.000 60.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 20.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 24.00C throttling range 2.00C integral action time 60.0s.
    0    5  14.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 60.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 26.00C throttling range 2.00C integral action time 60.0s.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    5   0.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 60.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 26.00C throttling range 2.00C integral action time 60.0s.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    5   0.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 60.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 26.00C throttling range 2.00C integral action time 60.0s.
*loop   3 floor_heating
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in floor_heat.), start @, data items
  3000.000 0.000 3000.000 0.000 35.000 100.000 1.000 12.000 0.000 0.000 0.000 15.000 26.000  # Ideal multi-sensor: max heat cp 3000.W min heat cp 0.W max cool cp 3000.W min heat cp 0.W Heat stpt 35.0C cool stpt 100.0C Aux:senses dry bulb T in floor_heat. h/c 15.0 26.0
    0   19   6.000  13.     # ctl type, law (senses dry bulb temperature in floor_heat.), start @, data items
  3000.000 0.000 3000.000 0.000 35.000 100.000 1.000 12.000 0.000 0.000 0.000 20.000 24.000  # Ideal multi-sensor: max heat cp 3000.W min heat cp 0.W max cool cp 3000.W min heat cp 0.W Heat stpt 35.0C cool stpt 100.0C Aux:senses dry bulb T in floor_heat. h/c 20.0 24.0
    0   19  18.000  13.     # ctl type, law (senses dry bulb temperature in floor_heat.), start @, data items
  3000.000 0.000 3000.000 0.000 35.000 100.000 1.000 12.000 0.000 0.000 0.000 15.000 26.000  # Ideal multi-sensor: max heat cp 3000.W min heat cp 0.W max cool cp 3000.W min heat cp 0.W Heat stpt 35.0C cool stpt 100.0C Aux:senses dry bulb T in floor_heat. h/c 15.0 26.0
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in floor_heat.), start @, data items
  3000.000 0.000 3000.000 0.000 35.000 100.000 1.000 12.000 0.000 0.000 0.000 15.000 26.000  # Ideal multi-sensor: max heat cp 3000.W min heat cp 0.W max cool cp 3000.W min heat cp 0.W Heat stpt 35.0C cool stpt 100.0C Aux:senses dry bulb T in floor_heat. h/c 15.0 26.0
    0   19   7.000  13.     # ctl type, law (senses dry bulb temperature in floor_heat.), start @, data items
  3000.000 0.000 3000.000 0.000 35.000 100.000 1.000 12.000 0.000 0.000 0.000 20.000 24.000  # Ideal multi-sensor: max heat cp 3000.W min heat cp 0.W max cool cp 3000.W min heat cp 0.W Heat stpt 35.0C cool stpt 100.0C Aux:senses dry bulb T in floor_heat. h/c 20.0 24.0
    0   19  14.000  13.     # ctl type, law (senses dry bulb temperature in floor_heat.), start @, data items
  3000.000 0.000 3000.000 0.000 35.000 100.000 1.000 12.000 0.000 0.000 0.000 15.000 26.000  # Ideal multi-sensor: max heat cp 3000.W min heat cp 0.W max cool cp 3000.W min heat cp 0.W Heat stpt 35.0C cool stpt 100.0C Aux:senses dry bulb T in floor_heat. h/c 15.0 26.0
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in floor_heat.), start @, data items
  3000.000 0.000 3000.000 0.000 35.000 100.000 1.000 12.000 0.000 0.000 0.000 15.000 26.000  # Ideal multi-sensor: max heat cp 3000.W min heat cp 0.W max cool cp 3000.W min heat cp 0.W Heat stpt 35.0C cool stpt 100.0C Aux:senses dry bulb T in floor_heat. h/c 15.0 26.0
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in floor_heat.), start @, data items
  3000.000 0.000 3000.000 0.000 35.000 100.000 1.000 12.000 0.000 0.000 0.000 15.000 26.000  # Ideal multi-sensor: max heat cp 3000.W min heat cp 0.W max cool cp 3000.W min heat cp 0.W Heat stpt 35.0C cool stpt 100.0C Aux:senses dry bulb T in floor_heat. h/c 15.0 26.0
*loop   4 separateONOFF
   -2    0   50    0        # senses a mix of dry bulb 50% and MRT in the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   10   0.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  1400.000 1400.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 1400.00W cooling capacity 1400.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    0   10   6.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  1400.000 1400.000 19.000 20.000 25.000 24.000  # separate ON/OFF flux: heating capacity 1400.00W cooling capacity 1400.00W heating on below 19.00C heating off above 20.00C cooling on above 25.00C cooling off below 24.00C.
    0   10  18.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  1400.000 1400.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 1400.00W cooling capacity 1400.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0   10   0.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  1400.000 1400.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 1400.00W cooling capacity 1400.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    0   10   7.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  1400.000 1400.000 19.000 20.000 25.000 24.000  # separate ON/OFF flux: heating capacity 1400.00W cooling capacity 1400.00W heating on below 19.00C heating off above 20.00C cooling on above 25.00C cooling off below 24.00C.
    0   10  14.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  1400.000 1400.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 1400.00W cooling capacity 1400.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0   10   0.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  1400.000 1400.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 1400.00W cooling capacity 1400.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0   10   0.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  1400.000 1400.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 1400.00W cooling capacity 1400.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
*loop   5 dummy_floor_heating
   -2    0   50    0        # senses a mix of dry bulb 50% and MRT in the current zone.
   12    0    0             # actuates the air point in floor_heat.
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  20.000 0.000 20.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 20.0W. cooling capacity 20.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0    1   6.000   7.     # ctl type, law (basic control), start @, data items
  20.000 0.000 20.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 20.0W. cooling capacity 20.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  18.000   7.     # ctl type, law (basic control), start @, data items
  20.000 0.000 20.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 20.0W. cooling capacity 20.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  20.000 0.000 20.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 20.0W. cooling capacity 20.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  20.000 0.000 20.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 20.0W. cooling capacity 20.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  14.000   7.     # ctl type, law (basic control), start @, data items
  20.000 0.000 20.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 20.0W. cooling capacity 20.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  20.000 0.000 20.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 20.0W. cooling capacity 20.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  20.000 0.000 20.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 20.0W. cooling capacity 20.0W. heating setpoint 15.00C cooling setpoint 26.00C.
*loop   6 match mid to low void
    8    0    0    0        # senses dry bulb temperature in void_low.
    8    0    0             # actuates the air point in void_low.
    1                       # all day types have same control
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   11   0.000  12.     # ctl type, law (senses dry bulb temperature in mid_void.), start @, data items
  2000.000 0.000 2000.000 0.000 1.000 3.000 16.000 0.000 0.000 0.000 1.000 0.000  # match temperature (ideal): max heat cp 2000.W min heat cp 0.W max cool cp 2000.W min heat cp 0.W Aux sensors 1. mean value @senses dry bulb T in mid_void. scale 1.00 offset 0.00
*loop   7 match mid to high void
   18    0    0    0        # senses dry bulb temperature in upper_void.
   18    0    0             # actuates the air point in upper_void.
    1                       # all day types have same control
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   11   0.000  12.     # ctl type, law (senses dry bulb temperature in mid_void.), start @, data items
  2000.000 0.000 2000.000 0.000 1.000 3.000 16.000 0.000 0.000 0.000 1.000 0.000  # match temperature (ideal): max heat cp 2000.W min heat cp 0.W max cool cp 2000.W min heat cp 0.W Aux sensors 1. mean value @senses dry bulb T in mid_void. scale 1.00 offset 0.00
*loop   8 variable_suplyT
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    8   0.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 15.000 26.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 15.00C room cooling setpoint 26.00 mean value @
    0    8   6.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 20.000 24.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 20.00C room cooling setpoint 24.00 mean value @
    0    8  18.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 15.000 26.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 15.00C room cooling setpoint 26.00 mean value @
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    8   0.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 15.000 26.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 15.00C room cooling setpoint 26.00 mean value @
    0    8   7.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 20.000 24.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 20.00C room cooling setpoint 24.00 mean value @
    0    8  14.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 15.000 26.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 15.00C room cooling setpoint 26.00 mean value @
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    8   0.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 15.000 26.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 15.00C room cooling setpoint 26.00 mean value @
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    8   0.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 15.000 26.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 15.00C room cooling setpoint 26.00 mean value @
*loop   9 VAV_CV
   13    0    0    0        # senses dry bulb temperature in room_vave.
   13    0    0             # actuates the air point in room_vave.
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0   22   6.000   6.     # ctl type, law (VAV and CAV air based), start @, data items
  1400.000 11.000 20.000 0.166 0.056 0.000  # VAV and CAV air based: reheat cap 1400.00W air supply temp 11.000C room setpoint 20.000C max air flow rate 0.1666m^3/s min air flow rate 0.0560m^3/s
    0    1  18.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0   22   7.000   6.     # ctl type, law (VAV and CAV air based), start @, data items
  1400.000 11.000 20.000 0.166 0.056 0.000  # VAV and CAV air based: reheat cap 1400.00W air supply temp 11.000C room setpoint 20.000C max air flow rate 0.1666m^3/s min air flow rate 0.0560m^3/s
    0    1  14.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
*loop  10 master
   -2    9   50    0        # senses mix of dry bulb 50% & MRT in room_master.
    9    0    0             # actuates the air point in room_master.
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0    1   6.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  18.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  14.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
*loop  11 slave_one
    9    0    0    0        # senses dry bulb temperature in room_master.
   10    0    0             # actuates the air point in room_slave1.
    0                       # day types follow calendar  4
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   21   0.000   3.     # ctl type, law (slave capacity controller), start @, data items
10.000 1000.000 1000.000    # master/slave control: index of master control loop10 slave max heating capacity 1000.00 slave max cooling capacity 1000.00.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0   21   0.000   3.     # ctl type, law (slave capacity controller), start @, data items
10.000 1000.000 1000.000    # master/slave control: index of master control loop10 slave max heating capacity 1000.00 slave max cooling capacity 1000.00.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0   21   0.000   3.     # ctl type, law (slave capacity controller), start @, data items
10.000 1000.000 1000.000    # master/slave control: index of master control loop10 slave max heating capacity 1000.00 slave max cooling capacity 1000.00.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0   21   0.000   3.     # ctl type, law (slave capacity controller), start @, data items
10.000 1000.000 1000.000    # master/slave control: index of master control loop10 slave max heating capacity 1000.00 slave max cooling capacity 1000.00.
*loop  12 slave_two
    9    0    0    0        # senses dry bulb temperature in room_master.
   11    0    0             # actuates the air point in room_slave2.
    0                       # day types follow calendar  4
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   21   0.000   3.     # ctl type, law (slave capacity controller), start @, data items
10.000 800.000 800.000      # master/slave control: index of master control loop10 slave max heating capacity 800.00 slave max cooling capacity 800.00.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0   21   0.000   3.     # ctl type, law (slave capacity controller), start @, data items
10.000 800.000 800.000      # master/slave control: index of master control loop10 slave max heating capacity 800.00 slave max cooling capacity 800.00.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0   21   0.000   3.     # ctl type, law (slave capacity controller), start @, data items
10.000 800.000 1000.000     # master/slave control: index of master control loop10 slave max heating capacity 800.00 slave max cooling capacity 1000.00.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0   21   0.000   3.     # ctl type, law (slave capacity controller), start @, data items
10.000 800.000 1000.000     # master/slave control: index of master control loop10 slave max heating capacity 800.00 slave max cooling capacity 1000.00.
*loop  13 time_prop_ONOFF
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   13   0.000  12.     # ctl type, law (time-proportional ctl), start @, data items
  1000.000 1000.000 15.000 16.000 26.000 25.000 10.000 5.000 5.000 10.000 5.000 5.000  # time proportioning ON/OFF: heat cap 1400.00W cool cap 1400.00W heat ON 15.00C heat OFF 16.00C cool ON 26.00C cool OFF 25.00C tot heat 10.mn min heat ON 5.mn min heat OFF 5.mn tot cool mnts10. min cool ON 5.mn min cool OFF 5.mn.
    0   13   6.000  12.     # ctl type, law (time-proportional ctl), start @, data items
  1400.000 1400.000 19.000 20.000 25.000 24.000 10.000 5.000 5.000 10.000 5.000 5.000  # time proportioning ON/OFF: heat cap 1400.00W cool cap 1400.00W heat ON 18.00C heat OFF 20.00C cool ON 25.00C cool OFF 24.00C tot heat 10.mn min heat ON 5.mn min heat OFF 5.mn tot cool mnts10. min cool ON 5.mn min cool OFF 5.mn.
    0   13  18.000  12.     # ctl type, law (time-proportional ctl), start @, data items
  1000.000 1000.000 15.000 16.000 26.000 25.000 10.000 5.000 5.000 10.000 5.000 5.000  # time proportioning ON/OFF: heat cap 1400.00W cool cap 1400.00W heat ON 15.00C heat OFF 16.00C cool ON 26.00C cool OFF 25.00C tot heat 10.mn min heat ON 5.mn min heat OFF 5.mn tot cool mnts10. min cool ON 5.mn min cool OFF 5.mn.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0   13   0.000  12.     # ctl type, law (time-proportional ctl), start @, data items
  1000.000 1000.000 15.000 16.000 26.000 25.000 10.000 5.000 5.000 10.000 5.000 5.000  # time proportioning ON/OFF: heat cap 1400.00W cool cap 1400.00W heat ON 15.00C heat OFF 16.00C cool ON 26.00C cool OFF 25.00C tot heat 10.mn min heat ON 5.mn min heat OFF 5.mn tot cool mnts10. min cool ON 5.mn min cool OFF 5.mn.
    0   13   7.000  12.     # ctl type, law (time-proportional ctl), start @, data items
  1400.000 1400.000 19.000 20.000 25.000 24.000 10.000 5.000 5.000 10.000 5.000 5.000  # time proportioning ON/OFF: heat cap 1400.00W cool cap 1400.00W heat ON 18.00C heat OFF 20.00C cool ON 25.00C cool OFF 24.00C tot heat 10.mn min heat ON 5.mn min heat OFF 5.mn tot cool mnts10. min cool ON 5.mn min cool OFF 5.mn.
    0   13  14.000  12.     # ctl type, law (time-proportional ctl), start @, data items
  1000.000 1000.000 15.000 16.000 26.000 25.000 10.000 5.000 5.000 10.000 5.000 5.000  # time proportioning ON/OFF: heat cap 1400.00W cool cap 1400.00W heat ON 15.00C heat OFF 16.00C cool ON 26.00C cool OFF 25.00C tot heat 10.mn min heat ON 5.mn min heat OFF 5.mn tot cool mnts10. min cool ON 5.mn min cool OFF 5.mn.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0   13   0.000  12.     # ctl type, law (time-proportional ctl), start @, data items
  1000.000 1000.000 15.000 16.000 26.000 25.000 10.000 5.000 5.000 10.000 5.000 5.000  # time proportioning ON/OFF: heat cap 1400.00W cool cap 1400.00W heat ON 15.00C heat OFF 16.00C cool ON 26.00C cool OFF 25.00C tot heat 10.mn min heat ON 5.mn min heat OFF 5.mn tot cool mnts10. min cool ON 5.mn min cool OFF 5.mn.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0   13   0.000  12.     # ctl type, law (time-proportional ctl), start @, data items
  1000.000 1000.000 15.000 16.000 26.000 25.000 10.000 5.000 5.000 10.000 5.000 5.000  # time proportioning ON/OFF: heat cap 1400.00W cool cap 1400.00W heat ON 15.00C heat OFF 16.00C cool ON 26.00C cool OFF 25.00C tot heat 10.mn min heat ON 5.mn min heat OFF 5.mn tot cool mnts10. min cool ON 5.mn min cool OFF 5.mn.
*loop  14 alt_var_suplyT
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    8   0.000   6.     # ctl type, law (variable supply), start @, data items
  40.000 14.000 0.056 16.000 26.000 0.000  # variable supply temp: max supply T 40.00C min supply T 14.00C air flow rate 0.0560(m^3/s) room heating setpoint 16.00C room cooling setpoint 26.00 basic control:
    0    8   6.000   6.     # ctl type, law (variable supply), start @, data items
  40.000 14.000 0.056 20.000 24.000 0.000  # variable supply temp: max supply T 40.00C min supply T 14.00C air flow rate 0.0560(m^3/s) room heating setpoint 20.00C room cooling setpoint 24.00 basic control:
    0    8  18.000   6.     # ctl type, law (variable supply), start @, data items
  40.000 14.000 0.056 16.000 26.000 0.000  # variable supply temp: max supply T 40.00C min supply T 14.00C air flow rate 0.0560(m^3/s) room heating setpoint 16.00C room cooling setpoint 26.00 basic control:
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    8   0.000   6.     # ctl type, law (variable supply), start @, data items
  40.000 14.000 0.056 16.000 26.000 0.000  # variable supply temp: max supply T 40.00C min supply T 14.00C air flow rate 0.0560(m^3/s) room heating setpoint 16.00C room cooling setpoint 26.00 basic control:
    0    8   7.000   6.     # ctl type, law (variable supply), start @, data items
  40.000 14.000 0.056 20.000 24.000 0.000  # variable supply temp: max supply T 40.00C min supply T 14.00C air flow rate 0.0560(m^3/s) room heating setpoint 20.00C room cooling setpoint 24.00 basic control:
    0    8  14.000   6.     # ctl type, law (variable supply), start @, data items
  40.000 14.000 0.056 16.000 26.000 0.000  # variable supply temp: max supply T 40.00C min supply T 14.00C air flow rate 0.0560(m^3/s) room heating setpoint 16.00C room cooling setpoint 26.00 basic control:
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    8   0.000   6.     # ctl type, law (variable supply), start @, data items
  40.000 14.000 0.056 16.000 26.000 0.000  # variable supply temp: max supply T 40.00C min supply T 14.00C air flow rate 0.0560(m^3/s) room heating setpoint 16.00C room cooling setpoint 26.00 basic control:
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    8   0.000   6.     # ctl type, law (variable supply), start @, data items
  35.000 10.000 0.056 16.000 26.000 0.000  # variable supply temp: max supply T 35.00C min supply T 10.00C air flow rate 0.0560(m^3/s) room heating setpoint 16.00C room cooling setpoint 26.00 basic control:
*loop  15 threepos
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   14   0.000  14.     # ctl type, law (floating control), start @, data items
  16.000 2.000 1.000 1.000 26.000 2.000 1.000 1.000 1000.000 0.000 5.000 1000.000 0.000 5.000  # floating 3-pos: heat sp 16.00C ht dbd 2.00C ht shut df 1.00C ht open df 2.00C cool sp 26.00C cl dbd 2.00C cl open df 1.00C cl shut df 1.00C max ht cap 1400.0W min ht cap 0.0W ROC ht 1.ts max cl cap 1400.0W min cl cap 0.0W ROC cl 1.ts.
    0   14   6.000  14.     # ctl type, law (floating control), start @, data items
  20.000 2.000 1.000 1.000 24.000 2.000 1.000 1.000 1400.000 0.000 5.000 1400.000 0.000 5.000  # floating 3-pos: heat sp 20.00C ht dbd 2.00C ht shut df 1.00C ht open df 2.00C cool sp 24.00C cl dbd 2.00C cl open df 1.00C cl shut df 1.00C max ht cap 1400.0W min ht cap 0.0W ROC ht 1.ts max cl cap 1400.0W min cl cap 0.0W ROC cl 1.ts.
    0   14  18.000  14.     # ctl type, law (floating control), start @, data items
  16.000 2.000 1.000 1.000 26.000 2.000 1.000 1.000 1000.000 0.000 5.000 1000.000 0.000 5.000  # floating 3-pos: heat sp 16.00C ht dbd 2.00C ht shut df 1.00C ht open df 2.00C cool sp 26.00C cl dbd 2.00C cl open df 1.00C cl shut df 1.00C max ht cap 1400.0W min ht cap 0.0W ROC ht 1.ts max cl cap 1400.0W min cl cap 0.0W ROC cl 1.ts.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0   14   0.000  14.     # ctl type, law (floating control), start @, data items
  16.000 2.000 1.000 2.000 26.000 2.000 1.000 1.000 1000.000 0.000 10.000 1000.000 0.000 10.000  # floating 3-pos: heat sp 16.00C ht dbd 2.00C ht shut df 1.00C ht open df 2.00C cool sp 26.00C cl dbd 2.00C cl open df 1.00C cl shut df 1.00C max ht cap 1400.0W min ht cap 0.0W ROC ht 1.ts max cl cap 1400.0W min cl cap 0.0W ROC cl 1.ts.
    0   14   7.000  14.     # ctl type, law (floating control), start @, data items
  20.000 2.000 1.000 2.000 24.000 2.000 1.000 1.000 1400.000 0.000 10.000 1400.000 0.000 10.000  # floating 3-pos: heat sp 20.00C ht dbd 2.00C ht shut df 1.00C ht open df 2.00C cool sp 24.00C cl dbd 2.00C cl open df 1.00C cl shut df 1.00C max ht cap 1400.0W min ht cap 0.0W ROC ht 1.ts max cl cap 1400.0W min cl cap 0.0W ROC cl 1.ts.
    0   14  14.000  14.     # ctl type, law (floating control), start @, data items
  16.000 2.000 1.000 2.000 26.000 2.000 1.000 1.000 1000.000 0.000 10.000 1000.000 0.000 10.000  # floating 3-pos: heat sp 16.00C ht dbd 2.00C ht shut df 1.00C ht open df 2.00C cool sp 26.00C cl dbd 2.00C cl open df 1.00C cl shut df 1.00C max ht cap 1400.0W min ht cap 0.0W ROC ht 1.ts max cl cap 1400.0W min cl cap 0.0W ROC cl 1.ts.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0   14   0.000  14.     # ctl type, law (floating control), start @, data items
  16.000 2.000 1.000 2.000 26.000 2.000 1.000 1.000 1400.000 0.000 5.000 1400.000 0.000 5.000  # floating 3-pos: heat sp 16.00C ht dbd 2.00C ht shut df 1.00C ht open df 2.00C cool sp 26.00C cl dbd 2.00C cl open df 1.00C cl shut df 1.00C max ht cap 1400.0W min ht cap 0.0W ROC ht 1.ts max cl cap 1400.0W min cl cap 0.0W ROC cl 1.ts.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0   14   0.000  14.     # ctl type, law (floating control), start @, data items
  16.000 2.000 1.000 2.000 26.000 2.000 1.000 1.000 1400.000 0.000 5.000 1400.000 0.000 5.000  # floating 3-pos: heat sp 16.00C ht dbd 2.00C ht shut df 1.00C ht open df 2.00C cool sp 26.00C cl dbd 2.00C cl open df 1.00C cl shut df 1.00C max ht cap 1400.0W min ht cap 0.0W ROC ht 1.ts max cl cap 1400.0W min cl cap 0.0W ROC cl 1.ts.
*loop  16 prop_no_I
    2    0    0    0        # senses dry bulb temperature in room_altVAV.
    2    0    0             # actuates the air point in room_altVAV.
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    5   0.000   9.     # ctl type, law (basic proportional), start @, data items
  1.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000  # proportional: max heating 1400.0W min heating 0.0W heating spt 15.00C throttling range 2.00C. Max cooling 1400.0C min cooling 0.0W cooling spt 26.00C throttling range 2.00C.
    0    5   6.000   9.     # ctl type, law (basic proportional), start @, data items
  1.000 1400.000 0.000 20.000 2.000 1400.000 0.000 24.000 2.000  # proportional: max heating 1400.0W min heating 0.0W heating spt 20.00C throttling range 2.00C. Max cooling 1400.0C min cooling 0.0W cooling spt 24.00C throttling range 2.00C.
    0    5  18.000   9.     # ctl type, law (basic proportional), start @, data items
  1.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000  # proportional: max heating 1400.0W min heating 0.0W heating spt 15.00C throttling range 2.00C. Max cooling 1400.0C min cooling 0.0W cooling spt 26.00C throttling range 2.00C.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    5   0.000   9.     # ctl type, law (basic proportional), start @, data items
  1.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000  # proportional: max heating 1400.0W min heating 0.0W heating spt 15.00C throttling range 2.00C. Max cooling 1400.0C min cooling 0.0W cooling spt 26.00C throttling range 2.00C.
    0    5   7.000   9.     # ctl type, law (basic proportional), start @, data items
  1.000 1400.000 0.000 20.000 2.000 1400.000 0.000 24.000 2.000  # proportional: max heating 1400.0W min heating 0.0W heating spt 20.00C throttling range 2.00C. Max cooling 1400.0C min cooling 0.0W cooling spt 24.00C throttling range 2.00C.
    0    5  14.000   9.     # ctl type, law (basic proportional), start @, data items
  1.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000  # proportional: max heating 1400.0W min heating 0.0W heating spt 15.00C throttling range 2.00C. Max cooling 1400.0C min cooling 0.0W cooling spt 26.00C throttling range 2.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    5   0.000   9.     # ctl type, law (basic proportional), start @, data items
  1.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000  # proportional: max heating 1400.0W min heating 0.0W heating spt 15.00C throttling range 2.00C. Max cooling 1400.0C min cooling 0.0W cooling spt 26.00C throttling range 2.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    5   0.000   9.     # ctl type, law (basic proportional), start @, data items
  1.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000  # proportional: max heating 1400.0W min heating 0.0W heating spt 15.00C throttling range 2.00C. Max cooling 1400.0C min cooling 0.0W cooling spt 26.00C throttling range 2.00C.
*loop  17 prop+D
    6    0    0    0        # senses dry bulb temperature in room_altvars.
    6    0    0             # actuates the air point in room_altvars.
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    5   0.000  10.     # ctl type, law (basic proportional), start @, data items
  3.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 120.000  # proportional+D: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0 W cool spt 26.00C throttling range 2.00C derivative action time 120.0s.
    0    5   6.000  10.     # ctl type, law (basic proportional), start @, data items
  3.000 1400.000 0.000 20.000 2.000 1400.000 0.000 24.000 2.000 120.000  # proportional+D: max heat 1400.0W min heat 0.0W heat spt 20.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0 W cool spt 24.00C throttling range 2.00C derivative action time 120.0s.
    0    5  18.000  10.     # ctl type, law (basic proportional), start @, data items
  3.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 120.000  # proportional+D: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0 W cool spt 26.00C throttling range 2.00C derivative action time 120.0s.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    5   0.000  10.     # ctl type, law (basic proportional), start @, data items
  3.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 120.000  # proportional+D: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0 W cool spt 26.00C throttling range 2.00C derivative action time 120.0s.
    0    5   7.000  10.     # ctl type, law (basic proportional), start @, data items
  3.000 1400.000 0.000 20.000 2.000 1400.000 0.000 24.000 2.000 120.000  # proportional+D: max heat 1400.0W min heat 0.0W heat spt 20.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0 W cool spt 24.00C throttling range 2.00C derivative action time 120.0s.
    0    5  14.000  10.     # ctl type, law (basic proportional), start @, data items
  3.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 120.000  # proportional+D: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0 W cool spt 26.00C throttling range 2.00C derivative action time 120.0s.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    5   0.000  10.     # ctl type, law (basic proportional), start @, data items
  3.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 120.000  # proportional+D: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0 W cool spt 26.00C throttling range 2.00C derivative action time 120.0s.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    5   0.000  10.     # ctl type, law (basic proportional), start @, data items
  2.000 1400.000 0.000 15.000 2.000 1400.000 0.000 26.000 2.000 120.000  # proportional+I: max heat 1400.0W min heat 0.0W heat spt 15.00C throttling range 2.00C. Max cool 1400.0W min cool 0.0W cool spt 26.00C throttling range 2.00C integral action time 120.0s.
*loop  18 alt_VAV_CV
    2    0    0    0        # senses dry bulb temperature in room_altVAV.
    2    0    0             # actuates the air point in room_altVAV.
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0   22   6.000   6.     # ctl type, law (VAV and CAV air based), start @, data items
  2000.000 11.000 20.000 0.222 0.112 0.000  # VAV and CAV air based: reheat cap 2000.00W air supply temp 11.000C room setpoint 20.000C max air flow rate 0.2220m^3/s min air flow rate 0.1120m^3/s
    0    1  18.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    0   22   7.000   6.     # ctl type, law (VAV and CAV air based), start @, data items
  2000.000 11.000 20.000 0.222 0.112 0.000  # VAV and CAV air based: reheat cap 2000.00W air supply temp 11.000C room setpoint 20.000C max air flow rate 0.2220m^3/s min air flow rate 0.1120m^3/s
    0    1  14.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  1400.000 0.000 1400.000 0.000 15.000 26.000 0.000  # basic control: heating capacity 1400.0W. cooling capacity 1400.0W. heating setpoint 15.00C cooling setpoint 26.00C.
*loop  19 altONOFF
   -2    0   50    0        # senses a mix of dry bulb 50% and MRT in the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in weekdays
    0   10   0.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  800.000 1000.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 800.00W cooling capacity 1000.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    0   10   6.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  800.000 1000.000 19.000 20.000 24.000 22.000  # separate ON/OFF flux: heating capacity 800.00W cooling capacity 1000.00W heating on below 19.00C heating off above 20.00C cooling on above 24.00C cooling off below 22.00C.
    0   10  18.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  800.000 1000.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 800.00W cooling capacity 1000.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    1  365    3             # valid Fri-01-Jan - Sat-31-Dec, periods in saturday
    0   10   0.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  800.000 1000.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 800.00W cooling capacity 1000.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    0   10   7.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  800.000 1000.000 19.000 20.000 24.000 22.000  # separate ON/OFF flux: heating capacity 800.00W cooling capacity 1000.00W heating on below 19.00C heating off above 20.00C cooling on above 24.00C cooling off below 22.00C.
    0   10  14.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  800.000 1000.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 800.00W cooling capacity 1000.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in sunday
    0   10   0.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  800.000 1000.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 800.00W cooling capacity 1000.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
    1  365    1             # valid Fri-01-Jan - Sat-31-Dec, periods in holiday
    0   10   0.000   6.     # ctl type, law (separate ON/OFF flux), start @, data items
  800.000 1000.000 15.000 16.000 26.000 25.000  # separate ON/OFF flux: heating capacity 800.00W cooling capacity 1000.00W heating on below 15.00C heating off above 16.00C cooling on above 26.00C cooling off below 25.00C.
# Function:Zone links
 1,18,4,19,8,14,1,6,10,11,12,5,9,13,1,0,3,7
