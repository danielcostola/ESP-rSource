*CONTROL
*cdoc Inject 10kW at 0.5m depth (via thin zone) 10K/100m2 is ~100W/m2.
*building
*zdoc Senses the centre space of tunnel and attempts to maintain 12C.
*scope HEATCOOL    
   2                        # number of loops
*loop   1 bld_loop_01
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  5
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  5000.000 0.000 1000.000 0.000 10.000 35.000 0.000  # basic control: heating capacity 5000.0W. cooling capacity 1000.0W. heating setpoint 10.00C cooling setpoint 35.00C.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  5000.000 0.000 1000.000 0.000 10.000 35.000 0.000  # basic control: heating capacity 5000.0W. cooling capacity 1000.0W. heating setpoint 10.00C cooling setpoint 35.00C.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  5000.000 0.000 1000.000 0.000 10.000 35.000 0.000  # basic control: heating capacity 5000.0W. cooling capacity 1000.0W. heating setpoint 10.00C cooling setpoint 35.00C.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  5000.000 0.000 1000.000 0.000 8.000 35.000 0.000  # basic control: heating capacity 5000.0W. cooling capacity 1000.0W. heating setpoint 8.00C cooling setpoint 35.00C.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in planting
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  10000.000 0.000 1000.000 0.000 15.000 35.000 0.000  # basic control: heating capacity 10000.0W. cooling capacity 1000.0W. heating setpoint 15.00C cooling setpoint 35.00C.
*loop   2 earth_tube_ctl
    2    0    0    0        # senses dry bulb temperature in heater.
    2    0    0             # actuates the air point in heater.
    0                       # day types follow calendar  5
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in mid_z.), start @, data items
  10000.000 0.000 100.000 0.000 40.000 100.000 1.000 3.000 0.000 0.000 0.000 12.000 100.000  # Ideal multi-sensor: max heat cp 10000.W min heat cp 0.W max cool cp 100.W min heat cp 0.W Heat stpt 40.0C cool stpt 100.0C Aux:senses dry bulb T in mid_z. h/c 12.0 100.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in mid_z.), start @, data items
  10000.000 0.000 100.000 0.000 40.000 100.000 1.000 3.000 0.000 0.000 0.000 12.000 100.000  # Ideal multi-sensor: max heat cp 10000.W min heat cp 0.W max cool cp 100.W min heat cp 0.W Heat stpt 40.0C cool stpt 100.0C Aux:senses dry bulb T in mid_z. h/c 12.0 100.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in mid_z.), start @, data items
  10000.000 0.000 100.000 0.000 40.000 100.000 1.000 3.000 0.000 0.000 0.000 12.000 100.000  # Ideal multi-sensor: max heat cp 10000.W min heat cp 0.W max cool cp 100.W min heat cp 0.W Heat stpt 40.0C cool stpt 100.0C Aux:senses dry bulb T in mid_z. h/c 12.0 100.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in mid_z.), start @, data items
  10000.000 0.000 100.000 0.000 40.000 100.000 1.000 3.000 0.000 0.000 0.000 12.000 100.000  # Ideal multi-sensor: max heat cp 10000.W min heat cp 0.W max cool cp 100.W min heat cp 0.W Heat stpt 40.0C cool stpt 100.0C Aux:senses dry bulb T in mid_z. h/c 12.0 100.0
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in planting
    0   19   0.000  13.     # ctl type, law (senses dry bulb temperature in mid_z.), start @, data items
  10000.000 0.000 100.000 0.000 40.000 100.000 1.000 3.000 0.000 0.000 0.000 12.000 100.000  # Ideal multi-sensor: max heat cp 10000.W min heat cp 0.W max cool cp 100.W min heat cp 0.W Heat stpt 40.0C cool stpt 100.0C Aux:senses dry bulb T in mid_z. h/c 12.0 100.0
# Function:Zone links
 0,2,0,0
*mass flow
*fdoc below 10C narrow the door to 100mm over 20 make it 400mm or 24C make it 600mm
   2                        # number of loops
*loop   1 rear_vent
   -4    3    0    0        # senses node (3) mid_z
   -3   11    0             # actuates flow connection:  11 BW-Op04:024 - other_end_z via GrOpz04:024
    0                       # day types follow calendar  5
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.20000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.20 mid (>mid sp) 2.00 high (>high sp) 3.00.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.20000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.20 mid (>mid sp) 2.00 high (>high sp) 3.00.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.20000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.20 mid (>mid sp) 2.00 high (>high sp) 3.00.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.20000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.20 mid (>mid sp) 2.00 high (>high sp) 3.00.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in planting
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.50000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 2.00 high (>high sp) 3.00.
*loop   2 access_door
   -4    3    0    0        # senses node (3) mid_z
   -3    4    0             # actuates flow connection:   4 BDABi01:025 - end_z via DABiz01:025
    0                       # day types follow calendar  5
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.20000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.20 mid (>mid sp) 2.00 high (>high sp) 3.00.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.20000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.20 mid (>mid sp) 2.00 high (>high sp) 3.00.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.20000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.20 mid (>mid sp) 2.00 high (>high sp) 3.00.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.20000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.20 mid (>mid sp) 2.00 high (>high sp) 3.00.
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in planting
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  10.00000 20.00000 24.00000 0.50000 2.00000 3.00000  # range setpoints: low 10.00 mid 20.00 high 24.00 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 2.00 high (>high sp) 3.00.
