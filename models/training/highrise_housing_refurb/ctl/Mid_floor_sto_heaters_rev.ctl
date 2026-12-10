*CONTROL
*cdoc tarrif 7 timings of heat into core of storage heaters 100C limit
*building
*zdoc each storage heater core has thermostat in the room and charges if room less than 21C
*scope HEATCOOL    
  20                        # number of loops
*loop   1 A1_lounge_core
   50    0    0    0        # senses dry bulb temperature in core_A1_lng.
   50    0    0             # actuates the air point in core_A1_lng.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_liv.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 8.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_liv. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_liv.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 8.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_liv. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_liv.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 8.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_liv. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_liv.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 8.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_liv. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_liv.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 8.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_liv. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_liv.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 8.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_liv. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop   2 A1_hall_core
   52    0    0    0        # senses dry bulb temperature in core_A1_ha.
   52    0    0             # actuates the air point in core_A1_ha.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 4.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 4.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 4.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 4.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 4.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 4.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_hall. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop   3 A1_br1_core
   54    0    0    0        # senses dry bulb temperature in core_A1_br1.
   54    0    0             # actuates the air point in core_A1_br1.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 3.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed1. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 3.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed1. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 3.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed1. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 3.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed1. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 3.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed1. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 3.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed1. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop   4 A1_bed2_core
   56    0    0    0        # senses dry bulb temperature in core_A1_bed2.
   56    0    0             # actuates the air point in core_A1_bed2.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed2.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 2.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed2. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed2.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 2.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed2. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed2.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 2.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed2. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed2.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 2.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed2. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed2.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 2.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed2. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A1_bed2.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 2.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A1_bed2. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop   5 A2_lunge_core
   58    0    0    0        # senses dry bulb temperature in core_A2_lng.
   58    0    0             # actuates the air point in core_A2_lng.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 13.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 13.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_living. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 13.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 13.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_living. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 13.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 13.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_living. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop   6 A2_hall_core
   60    0    0    0        # senses dry bulb temperature in core_A2_ha.
   60    0    0             # actuates the air point in core_A2_ha.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 9.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 9.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 9.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 9.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 9.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 9.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_hall. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop   7 A2_bed_core
   62    0    0    0        # senses dry bulb temperature in core_A2_bed.
   62    0    0             # actuates the air point in core_A2_bed.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 12.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_bed. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 12.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_bed. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 12.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_bed. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 12.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_bed. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A2_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 12.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_bed. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A2_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 12.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A2_bed. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop   8 A3_lounge_core
   64    0    0    0        # senses dry bulb temperature in core_A3_lng.
   64    0    0             # actuates the air point in core_A3_lng.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 18.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 18.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_living. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 18.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 18.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_living. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 18.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_living.), start @, data items
  2100.000 0.000 100.000 0.000 100.000 600.000 1.000 18.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2100.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_living. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop   9 A3_hall_core
   66    0    0    0        # senses dry bulb temperature in core_A3_ha.
   66    0    0             # actuates the air point in core_A3_ha.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 16.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 16.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 16.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 16.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 16.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_hall.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 16.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_hall. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  10 A3_bed_core
   68    0    0    0        # senses dry bulb temperature in core_A3_bed.
   68    0    0             # actuates the air point in core_A3_bed.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_bedroom.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 17.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_bedroom. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_bedroom.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 17.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_bedroom. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_bedroom.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 17.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_bedroom. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_bedroom.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 17.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_bedroom. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A3_bedroom.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 17.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_bedroom. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A3_bedroom.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 17.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A3_bedroom. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  11 A4_lounge_core
   70    0    0    0        # senses dry bulb temperature in core_A4_lng.
   70    0    0             # actuates the air point in core_A4_lng.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_lounge.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 28.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_lounge. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_lounge.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 28.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_lounge. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_lounge.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 28.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_lounge. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_lounge.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 28.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_lounge. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_lounge.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 28.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_lounge. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_lounge.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 28.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_lounge. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  12 A4_hall_core
   72    0    0    0        # senses dry bulb temperature in core_A4_ha.
   72    0    0             # actuates the air point in core_A4_ha.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 24.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 24.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 24.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 24.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 24.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 24.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_hall. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  13 A4_bed_core
   74    0    0    0        # senses dry bulb temperature in core_A4_bed.
   74    0    0             # actuates the air point in core_A4_bed.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_bedroom.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 27.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_bedroom. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_bedroom.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 27.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_bedroom. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_bedroom.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 27.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_bedroom. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_bedroom.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 27.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_bedroom. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A4_bedroom.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 27.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_bedroom. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A4_bedroom.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 27.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A4_bedroom. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  14 A5_lounge_core
   76    0    0    0        # senses dry bulb temperature in core_A5_lng.
   76    0    0             # actuates the air point in core_A5_lng.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 42.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 42.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_living. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 42.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 42.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_living. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 42.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 42.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_living. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  15 A5_hall_core
   78    0    0    0        # senses dry bulb temperature in core_A5_ha.
   78    0    0             # actuates the air point in core_A5_ha.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 38.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 38.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 38.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 38.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 38.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 38.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_hall. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  16 A5_bed_core
   80    0    0    0        # senses dry bulb temperature in core_A5_bed.
   80    0    0             # actuates the air point in core_A5_bed.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 41.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_bed. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 41.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_bed. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 41.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_bed. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 41.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_bed. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A5_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 41.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_bed. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A5_bed.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 41.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A5_bed. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  17 A6_lounge_core
   82    0    0    0        # senses dry bulb temperature in core_A6_lng.
   82    0    0             # actuates the air point in core_A6_lng.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 37.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 37.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_living. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 37.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 37.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_living. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 37.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_living. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_living.), start @, data items
  2200.000 0.000 100.000 0.000 100.000 600.000 1.000 37.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 2200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_living. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  18 A6_hall_core
   84    0    0    0        # senses dry bulb temperature in core_A6_ha.
   84    0    0             # actuates the air point in core_A6_ha.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 33.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 33.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 33.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 33.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_hall. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 33.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_hall. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_hall.), start @, data items
  1500.000 0.000 100.000 0.000 100.000 600.000 1.000 33.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1500.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_hall. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  19 A6_bed1_core
   86    0    0    0        # senses dry bulb temperature in core_A6_bed1.
   86    0    0             # actuates the air point in core_A6_bed1.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 32.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed1. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 32.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed1. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 32.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed1. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 32.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed1. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 32.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed1. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed1.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 32.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed1. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
*loop  20 A6_bed2_core
   88    0    0    0        # senses dry bulb temperature in core_A6_bed2.
   88    0    0             # actuates the air point in core_A6_bed2.
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed2.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 31.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed2. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed2.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 31.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed2. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed2.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 31.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed2. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed2.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 31.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed2. h/c 21.0 40.0
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed2.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 31.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed2. h/c 21.0 40.0
    0    2   7.000   0.     # ctl type, law (free floating), start @, data items
    0   19  23.000  13.     # ctl type, law (senses dry bulb temperature in A6_bed2.), start @, data items
  1200.000 0.000 100.000 0.000 100.000 600.000 1.000 31.000 0.000 0.000 0.000 21.000 40.000  # Ideal multi-sensor: max heat 1200.W min heat 0.W max cool 100.W min heat 0.W Heat setpoint 100.0C cool setpoint 600.0C Aux:senses dry bulb T in A6_bed2. h/c 21.0 40.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
# Function:Zone links
 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,2,0,3,0,4,0,5,0,6,0,7,0,8,0,9,0,10,0,11,0,12,0,13,0,14,0,15,0,16,0,17,0,18,0,19,0,20
*mass flow
*fdoc timed flow controls to upper vent of the heater cases
  25                        # number of loops
*loop   1 A1_bed_sto_vent
   -4    3    0    0        # senses node (3) A1_bed1
   -3   14    0             # actuates flow connection:  14 A1_bed1 - case_A1_br1 via GrOPz03:022
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop   2 A1_bed2_sto_vent
   -4    2    0    0        # senses node (2) A1_bed2
   -3    9    0             # actuates flow connection:   9 A1_bed2 - case_A1_bed2 via GrOPz02:025
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop   3 A1_hall_sto_vent
   -4    4    0    0        # senses node (4) A1_hall
   -3   21    0             # actuates flow connection:  21 A1_hall - case_A1_ha via GrOPz04:028
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop   4 A2_hall_sto_vent
   -4    9    0    0        # senses node (9) A2_hall
   -3   40    0             # actuates flow connection:  40 A2_hall - case_A2_ha via GrOPz09:027
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop   5 A2_bed_sto_vent
   -4   12    0    0        # senses node (12) A2_bed
   -3   50    0             # actuates flow connection:  50 A2_bed - case_A2_bed via GrOPz12:023
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop   6 A2_liv_sto_vent
   -4   13    0    0        # senses node (13) A2_living
   -3   55    0             # actuates flow connection:  55 A2_living - case_A2_lng via GrOPz13:023
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop   7 A1_liv_sto_vent
   -4    8    0    0        # senses node (8) A1_liv
   -3   33    0             # actuates flow connection:  33 A1_liv - case_A1_lng via GrOPz08:025
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop   8 A3_hall_sto_vent
   -4   16    0    0        # senses node (16) A3_hall
   -3   68    0             # actuates flow connection:  68 A3_hall - case_A3_ha via GrOPz16:029
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop   9 A3_bed_sto_vent
   -4   17    0    0        # senses node (17) A3_bedroom
   -3   72    0             # actuates flow connection:  72 A3_bedroom - case_A3_bed via GrOPz17:022
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  10 A3_liv_sto_vent
   -4   18    0    0        # senses node (18) A3_living
   -3   77    0             # actuates flow connection:  77 A3_living - case_A3_lng via GrOPz18:023
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  11 A4_hall_sto_vent
   -4   24    0    0        # senses node (24) A4_hall
   -3   95    0             # actuates flow connection:  95 A4_hall - case_A4_ha via GrOPz24:025
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  12 A4_bed_sto_vent
   -4   27    0    0        # senses node (27) A4_bedroom
   -3  105    0             # actuates flow connection: 105 A4_bedroom - case_A4_bed via GrOPz27:023
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  13 A4_lounge_sto_vent
   -4   28    0    0        # senses node (28) A4_lounge
   -3  110    0             # actuates flow connection: 110 A4_lounge - case_A4_lng via GrOPz28:023
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  14 A6_bed2_sto_vent
   -4   31    0    0        # senses node (31) A6_bed2
   -3  131    0             # actuates flow connection: 131 A6_bed2 - case_A6_bed2 via GrOPz31:025
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  15 A6_liv_sto_vent
   -4   37    0    0        # senses node (37) A6_living
   -3  151    0             # actuates flow connection: 151 A6_living - case_A6_lng via GrOPz37:025
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  16 A6_bed1_sto_vent
   -4   32    0    0        # senses node (32) A6_bed1
   -3  136    0             # actuates flow connection: 136 A6_bed1 - case_A6_bed1 via GrOPz32:022
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  17 A6_hall_sto_vent
   -4   33    0    0        # senses node (33) A6_hall
   -3  141    0             # actuates flow connection: 141 A6_hall - case_A6_ha via GrOPz33:027
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  18 A5_hall_sto_vent
   -4   38    0    0        # senses node (38) A5_hall
   -3  157    0             # actuates flow connection: 157 A5_hall - case_A5_ha via GrOPz38:027
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  19 A5_bed_sto_vent
   -4   41    0    0        # senses node (41) A5_bed
   -3  163    0             # actuates flow connection: 163 A5_bed - case_A5_bed via GrOPz41:023
    0                       # day types follow calendar  4
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.15000     # on/off setpoint 0.00 direct action ON fraction 0.150.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.25000     # on/off setpoint 0.00 direct action ON fraction 0.250.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1    0   7.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.30000     # on/off setpoint 0.00 direct action ON fraction 0.300.
    1    0  17.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.50000     # on/off setpoint 0.00 direct action ON fraction 0.500.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.20000     # on/off setpoint 0.00 direct action ON fraction 0.200.
*loop  20 A1_kit_extr
   -4    7    0    0        # senses node (7) A1_kitchen
   -3   28    0             # actuates flow connection:  28 A1_kitchen - BW-EX07:014 via GrEXz07:014
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
22.00000 1.00000 2.00000    # on/off setpoint 22.00 direct action ON fraction 2.000.
*loop  21 A2_kit_extr
   -4   11    0    0        # senses node (11) A2_kitchen
   -3   46    0             # actuates flow connection:  46 A2_kitchen - left_galery via GrEXz11:016
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
22.00000 1.00000 2.00000    # on/off setpoint 22.00 direct action ON fraction 2.000.
*loop  22 A3_kit_extract
   -4   14    0    0        # senses node (14) A3_kitchen
   -3   59    0             # actuates flow connection:  59 A3_kitchen - left_galery via GrEXz14:016
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
22.00000 1.00000 2.00000    # on/off setpoint 22.00 direct action ON fraction 2.000.
*loop  23 A4_kit_extr
   -4   26    0    0        # senses node (26) A4_kitchen
   -3  101    0             # actuates flow connection: 101 A4_kitchen - right_wlk via GrEXz26:016
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
22.00000 1.00000 2.00000    # on/off setpoint 22.00 direct action ON fraction 2.000.
*loop  24 A5_kit_extr
   -4   40    0    0        # senses node (40) A5_kitchen
   -3  159    0             # actuates flow connection: 159 A5_kitchen - right_wlk via GrEXz40:013
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
22.00000 1.00000 2.00000    # on/off setpoint 22.00 direct action ON fraction 2.000.
*loop  25 A6_kit_extr
   -4   36    0    0        # senses node (36) A6_kitchen
   -3  146    0             # actuates flow connection: 146 A6_kitchen - BW-EX36:014 via GrEXz36:014
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
22.00000 1.00000 2.00000    # on/off setpoint 22.00 direct action ON fraction 2.000.
