*CONTROL
*cdoc left vent at 60pc if equip <30  150pc if equip >50 and 200pc if >60C
*building
*zdoc no zone control description supplied
*scope HEATCOOL    
   1                        # number of loops
*loop   1 fresh_temper
   12    0    0    0        # senses dry bulb temperature in hvac.
   12    0    0             # actuates the air point in hvac.
    1                       # all day types have same control
    1  365    1             # valid Fri-01-Jan - Fri-31-Dec, periods in weekdays
    0   19   0.000  19.     # ctl type, law (senses dry bulb temperature in Right_Isle.), start @, data items
# Ideal multi-sensor: max heat cp 1000.W min heat cp 0.W max cool cp 1000.W min heat cp 0.W Heat stpt 12.0C cool stpt 28.0C Aux:senses dry bulb T in Entry_Area. h/c 10.0 30.0 senses dry bulb T in Right_Isle. h/c 10.0 30.0
  1000.000 0.000 1000.000 0.000 12.000 28.000 2.000 1.000 0.000 0.000 0.000 10.000 30.000 5.000 0.000 0.000 0.000 10.000
  30.000
# Function:Zone links
 0,0,0,0,0,0,0,0,0,0,0,1
*mass flow
*fdoc no flow control description supplied
   2                        # number of loops
*loop   1 left_vent
   -4    3    0    0        # senses node (3) Equipment
   -3    6    0             # actuates flow connection:   6 HVAC_duct - Left_Isle via GrMEI02:012
    1                       # all day types have same control
    1  365    1             # valid Fri-01-Jan - Fri-31-Dec, periods in weekdays
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  30.00000 50.00000 60.00000 0.60000 1.50000 2.00000  # range setpoints: low 30.00 mid 50.00 high 60.00 actuation ranges: low (< low sp) 0.60 mid (>mid sp) 1.50 high (>high sp) 2.00.
*loop   2 right_vent
   -4    4    0    0        # senses node (4) PSU_Zone
   -3   15    0             # actuates flow connection:  15 HVAC_duct - PSU_Zone via GrMEI04:017
    1                       # all day types have same control
    1  365    1             # valid Fri-01-Jan - Fri-31-Dec, periods in weekdays
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  30.00000 50.00000 60.00000 0.50000 1.50000 2.00000  # range setpoints: low 30.00 mid 50.00 high 60.00 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
