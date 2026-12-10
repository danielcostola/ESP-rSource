*CONTROL
*cdoc Simple ideal control for 1965 facade more capacity than refurb version. 18C until 7h00 then attempt to warm to 20C on reduced capacity
*building
*zdoc Initial 2 hours at reduced capacity as bricks heat up.
*scope HEATCOOL    
   1                        # number of loops
*loop   1 bld_loop_01
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  4
    1  365    6             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   2.000   7.     # ctl type, law (basic control), start @, data items
  1000.000 0.000 1000.000 0.000 17.000 100.000 0.000  # basic control: heating capacity 500.0W. cooling capacity 1000.0W. heating setpoint 17.00C cooling setpoint 100.00C.
    0    1   4.000   7.     # ctl type, law (basic control), start @, data items
  2000.000 0.000 1000.000 0.000 18.000 100.000 0.000  # basic control: heating capacity 1000.0W. cooling capacity 1000.0W. heating setpoint 18.00C cooling setpoint 100.00C.
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  2000.000 0.000 1000.000 0.000 20.000 100.000 0.000  # basic control: heating capacity 1000.0W. cooling capacity 1000.0W. heating setpoint 20.00C cooling setpoint 100.00C.
    0    1   9.000   7.     # ctl type, law (basic control), start @, data items
  2000.000 0.000 1000.000 0.000 20.000 100.000 0.000  # basic control: heating capacity 1000.0W. cooling capacity 1000.0W. heating setpoint 20.00C cooling setpoint 100.00C.
    0    2  22.000   0.     # ctl type, law (free floating), start @, data items
    1  365    6             # valid Mon-01-Jan - Mon-31-Dec, periods in saturday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   2.000   7.     # ctl type, law (basic control), start @, data items
  1000.000 0.000 1000.000 0.000 17.000 100.000 0.000  # basic control: heating capacity 500.0W. cooling capacity 1000.0W. heating setpoint 17.00C cooling setpoint 100.00C.
    0    1   4.000   7.     # ctl type, law (basic control), start @, data items
  2000.000 0.000 1000.000 0.000 18.000 100.000 0.000  # basic control: heating capacity 1000.0W. cooling capacity 1000.0W. heating setpoint 18.00C cooling setpoint 100.00C.
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  2000.000 0.000 1000.000 0.000 20.000 100.000 0.000  # basic control: heating capacity 1000.0W. cooling capacity 1000.0W. heating setpoint 20.00C cooling setpoint 100.00C.
    0    1  10.000   7.     # ctl type, law (basic control), start @, data items
  2000.000 0.000 1000.000 0.000 20.000 100.000 0.000  # basic control: heating capacity 1000.0W. cooling capacity 1000.0W. heating setpoint 20.00C cooling setpoint 100.00C.
    0    2  22.000   0.     # ctl type, law (free floating), start @, data items
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in sunday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   2.000   7.     # ctl type, law (basic control), start @, data items
  1000.000 0.000 1000.000 0.000 18.000 100.000 0.000  # basic control: heating capacity 500.0W. cooling capacity 1000.0W. heating setpoint 18.00C cooling setpoint 100.00C.
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  2000.000 0.000 1000.000 0.000 20.000 100.000 0.000  # basic control: heating capacity 1000.0W. cooling capacity 1000.0W. heating setpoint 20.00C cooling setpoint 100.00C.
    0    1  11.000   7.     # ctl type, law (basic control), start @, data items
  1000.000 0.000 1000.000 0.000 20.000 100.000 0.000  # basic control: heating capacity 500.0W. cooling capacity 1000.0W. heating setpoint 20.00C cooling setpoint 100.00C.
    0    2  22.000   0.     # ctl type, law (free floating), start @, data items
    1  365    3             # valid Mon-01-Jan - Mon-31-Dec, periods in holiday
    0    2   0.000   0.     # ctl type, law (free floating), start @, data items
    0    1   3.000   7.     # ctl type, law (basic control), start @, data items
  1000.000 0.000 1000.000 0.000 18.000 100.000 0.000  # basic control: heating capacity 800.0W. cooling capacity 1000.0W. heating setpoint 18.00C cooling setpoint 100.00C.
    0    1   7.000   7.     # ctl type, law (basic control), start @, data items
  500.000 0.000 1000.000 0.000 20.000 100.000 0.000  # basic control: heating capacity 300.0W. cooling capacity 1000.0W. heating setpoint 20.00C cooling setpoint 100.00C.
# Function:Zone links
 0,1,1,1,0,0,1,1,1,0,1,1,1,1,0,1,1,1,0,0,0,0,0,1,0,1,1,1,0,0,1,1,1,0,0,0,1,1,0,1,1,1,0,0,0,0,0,0
