*CONTROL
*cdoc initial control forcing ceiling below to match and ideal heat cool the occupied spaces (no mixing boxes used)
*building
*zdoc this control regime is a base case for comparison
*scope HEATCOOL    
   5                        # number of loops
*loop   1 air based Heat Cool
    8    0    0    0        # senses dry bulb temperature in ceiling_belo.
    8    0    0             # actuates the air point in ceiling_belo.
    1                       # all day types have same control
    1  365    1             # valid Wed-01-Jan - Wed-31-Dec, periods in weekday
    0   11   0.000  12.     # ctl type, law (senses dry bulb temperature in ceil_void.), start @, data items
  3000.000 0.000 3000.000 0.000 1.000 3.000 5.000 0.000 0.000 0.000 1.000 1.000  # match temperature (ideal): max heat 3000.W min heat 0.W max cool 3000.W min heat 0.W Aux sensors 1. mean value @senses dry bulb T in ceil_void. scale 1.00 offset 1.00
*loop   2 manager
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    1                       # all day types have same control
    1  365    3             # valid Wed-01-Jan - Wed-31-Dec, periods in weekday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 20.000 25.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 20.00C cooling setpoint 25.00C.
    0    2  18.000   0.     # ctl type, law (free floating), start @, data items
*loop   3 general
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    1                       # all day types have same control
    1  365    3             # valid Wed-01-Jan - Wed-31-Dec, periods in weekday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  5000.000 0.000 5000.000 0.000 20.000 25.000 0.000  # basic control: heating capacity 5000.0W. cooling capacity 5000.0W. heating setpoint 20.00C cooling setpoint 25.00C.
    0    2  18.000   0.     # ctl type, law (free floating), start @, data items
*loop   4 reception
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    1                       # all day types have same control
    1  365    3             # valid Wed-01-Jan - Wed-31-Dec, periods in weekday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  5000.000 0.000 5000.000 0.000 20.000 25.000 0.000  # basic control: heating capacity 5000.0W. cooling capacity 5000.0W. heating setpoint 20.00C cooling setpoint 25.00C.
    0    2  18.000   0.     # ctl type, law (free floating), start @, data items
*loop   5 conference
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    1                       # all day types have same control
    1  365    3             # valid Wed-01-Jan - Wed-31-Dec, periods in weekday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  5000.000 0.000 5000.000 0.000 20.000 25.000 0.000  # basic control: heating capacity 5000.0W. cooling capacity 5000.0W. heating setpoint 20.00C cooling setpoint 25.00C.
    0    2  18.000   0.     # ctl type, law (free floating), start @, data items
# Function:Zone links
 2,3,5,4,0,0,0,1,0,0
