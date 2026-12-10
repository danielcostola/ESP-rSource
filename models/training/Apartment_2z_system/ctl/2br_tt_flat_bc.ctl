*CONTROL
*cdoc ideal convective representation free flt till 6 19-23 till 9 then free float until 17h00 19-23C until 23h00 then free float
*building
*zdoc approximates the control applied in the detailed systems model
*scope HEATCOOL    
   1                        # number of loops
*loop   1 bld_loop_01
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   6.000   7.     # ctl type, law (basic control), start @, data items
  4000.000 0.000 4000.000 0.000 21.000 100.000 0.000  # basic control: heating capacity 4000.0W. cooling capacity 4000.0W. heating setpoint 21.00C cooling setpoint 100.00C.
    0    2   9.000   0.     # ctl type, law (free floating), start @, data items
    0    1  17.000   7.     # ctl type, law (basic control), start @, data items
  4000.000 0.000 4000.000 0.000 21.000 100.000 0.000  # basic control: heating capacity 4000.0W. cooling capacity 4000.0W. heating setpoint 21.00C cooling setpoint 100.00C.
    0    2  23.000   0.     # ctl type, law (free floating), start @, data items
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   6.000   7.     # ctl type, law (basic control), start @, data items
  4000.000 0.000 4000.000 0.000 21.000 100.000 0.000  # basic control: heating capacity 4000.0W. cooling capacity 4000.0W. heating setpoint 21.00C cooling setpoint 100.00C.
    0    2   9.000   0.     # ctl type, law (free floating), start @, data items
    0    1  17.000   7.     # ctl type, law (basic control), start @, data items
  4000.000 0.000 4000.000 0.000 21.000 100.000 0.000  # basic control: heating capacity 4000.0W. cooling capacity 4000.0W. heating setpoint 21.00C cooling setpoint 100.00C.
    0    2  23.000   0.     # ctl type, law (free floating), start @, data items
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   6.000   7.     # ctl type, law (basic control), start @, data items
  4000.000 0.000 4000.000 0.000 21.000 100.000 0.000  # basic control: heating capacity 4000.0W. cooling capacity 4000.0W. heating setpoint 21.00C cooling setpoint 100.00C.
    0    2   9.000   0.     # ctl type, law (free floating), start @, data items
    0    1  17.000   7.     # ctl type, law (basic control), start @, data items
  4000.000 0.000 4000.000 0.000 21.000 100.000 0.000  # basic control: heating capacity 4000.0W. cooling capacity 4000.0W. heating setpoint 21.00C cooling setpoint 100.00C.
    0    2  23.000   0.     # ctl type, law (free floating), start @, data items
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   6.000   7.     # ctl type, law (basic control), start @, data items
  4000.000 0.000 4000.000 0.000 21.000 100.000 0.000  # basic control: heating capacity 4000.0W. cooling capacity 4000.0W. heating setpoint 21.00C cooling setpoint 100.00C.
    0    2   9.000   0.     # ctl type, law (free floating), start @, data items
    0    1  17.000   7.     # ctl type, law (basic control), start @, data items
  4000.000 0.000 4000.000 0.000 21.000 100.000 0.000  # basic control: heating capacity 4000.0W. cooling capacity 4000.0W. heating setpoint 21.00C cooling setpoint 100.00C.
    0    2  23.000   0.     # ctl type, law (free floating), start @, data items
# Function:Zone links
 1,1
