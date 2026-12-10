*CONTROL
*cdoc minimal tempering to limit incoming air to 10C and not over 30C hyst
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
   1                        # number of loops
*loop   1 flow_loop_01
   -4    8    0    0        # senses node (8) Above_Equip
   -3    3    0             # actuates flow connection:   3 BW-Uc01:010 - Entry_Area via DoUcz01:010
    1                       # all day types have same control
    1  365    1             # valid Fri-01-Jan - Fri-31-Dec, periods in weekdays
    1    2   0.000   6.     # type (dry bulb > flow), law (low/default/mid/hi), start@
  18.00000 24.00000 28.00000 0.01000 2.00000 5.00000  # range setpoints: low 18.00 mid 24.00 high 28.00 actuation ranges: low (< low sp) 0.01 mid (>mid sp) 2.00 high (>high sp) 5.00.
