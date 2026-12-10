*CONTROL
*cdoc tempering of vent air 15-25C lower zones loose control mid-upper zones tighter controls.
*building
*zdoc mid and upper 20-24C during office hours. Mixed sensors and actuators.
*scope HEATCOOL    
   6                        # number of loops
*loop   1 mix_box_l
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  13.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   7.500   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
*loop   2 mix_box_m
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  13.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   7.500   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
*loop   3 mix_box_h
    0    0    0    0        # senses the temperature of the current zone.
    0    0    0             # actuates air point of the current zone
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  13.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   7.500   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 15.000 25.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 15.00C cooling setpoint 25.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
*loop   4 loose_12C-26C
   -2    0   60    0        # senses a mix of dry bulb 60% and MRT in the current zone.
   -2    0   80             # actuates mixed convective 80% /radiant flux in the current zone.
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1  13.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 10.000 30.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 10.00C cooling setpoint 30.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   7.500   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
*loop   5 mid_20-24C
   -2    0   60    0        # senses a mix of dry bulb 60% and MRT in the current zone.
   -2    0   80             # actuates mixed convective 80% /radiant flux in the current zone.
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  13.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   7.500   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
*loop   6 high_20-24C
   -2    0   60    0        # senses a mix of dry bulb 60% and MRT in the current zone.
   -2    0   80             # actuates mixed convective 80% /radiant flux in the current zone.
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  3000.000 0.000 3000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 3000.0W. cooling capacity 3000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  13.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   8.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    0    1   0.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
    0    1   7.500   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 20.000 24.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 20.00C cooling setpoint 24.00C.
    0    1  19.000   7.     # ctl type, law (basic control), start @, data items
  6000.000 0.000 6000.000 0.000 12.000 26.000 0.000  # basic control: heating capacity 6000.0W. cooling capacity 6000.0W. heating setpoint 12.00C cooling setpoint 26.00C.
# Function:Zone links
 4,4,4,4,4,1,5,5,5,5,5,0,2,0,6,6,6,6,6,3,0
*mass flow
*fdoc CO2 sensing mech vent during office hours - see model log file for details of various controls.
  14                        # number of loops
*loop   1 mix_to_off_bc
   -4    1    0    0        # senses node (1) office_bc
   -3    4    0             # actuates flow connection:   4 mix_op_man - office_bc via GrMEI01:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    1    0   0.000   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
    1    0   7.500   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
    1    0  19.500   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
*loop   2 mix_to_e+
   -4    2    0    0        # senses node (2) office_e+
   -3    8    0             # actuates flow connection:   8 mix_op_man - office_e+ via GrMEI02:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    1    0   0.000   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
    1    0   7.500   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
    1    0  19.500   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
*loop   3 miax_to_ash
   -4    3    0    0        # senses node (3) office_ash
   -3   12    0             # actuates flow connection:  12 mix_op_man - office_ash via GrMEI03:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    1    0   0.000   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
    1    0   7.500   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
    1    0  19.500   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
*loop   4 mix_to_2node
   -4    4    0    0        # senses node (4) office_2node
   -3   16    0             # actuates flow connection:  16 mix_op_man - office_2node via GrMEI04:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    0   7.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 1.00000     # on/off setpoint 0.00 direct action ON fraction 1.000.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    1    0   0.000   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
    1    0   7.500   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
    1    0  19.500   2.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000             # on/off setpoint 0.00 direct action ON fraction 0.000.
*loop   5 mix_to_bc_ctm
   -4    7    1    2        # senses node (7) off_bc_ctm, contaminant: CO2
   -3   21    0             # actuates flow connection:  21 mix_ctm - off_bc_ctm via GrMEI07:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    2   7.500   6.     # type (contam conc > flow), law (low/default/mid/hi), start@
  0.80000 1.00000 1.40000 0.50000 1.50000 2.00000  # range setpoints: low 0.80 mid 1.00 high 1.40 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    2   7.500   6.     # type (contam conc > flow), law (low/default/mid/hi), start@
  0.80000 1.00000 1.40000 0.50000 1.50000 2.00000  # range setpoints: low 0.80 mid 1.00 high 1.40 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 0.10000     # on/off setpoint 0.80 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    2   7.500   6.     # type (contam conc > flow), law (low/default/mid/hi), start@
  0.80000 1.00000 1.40000 0.50000 1.50000 2.00000  # range setpoints: low 0.80 mid 1.00 high 1.40 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 1.00000     # on/off setpoint 0.80 direct action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    2   7.500   6.     # type (contam conc > flow), law (low/default/mid/hi), start@
  0.80000 1.00000 1.40000 0.50000 1.50000 2.00000  # range setpoints: low 0.80 mid 1.00 high 1.40 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop   6 mix_to_e+_ctm
   -4    8    1    2        # senses node (8) off_e+_ctm, contaminant: CO2
   -3   25    0             # actuates flow connection:  25 mix_ctm - off_e+_ctm via GrMEI08:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    0   7.500   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 1.50000     # on/off setpoint 0.80 direct action ON fraction 1.500.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    0   7.500   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 1.50000     # on/off setpoint 0.80 direct action ON fraction 1.500.
   41    0  14.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 0.10000     # on/off setpoint 0.80 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 0.10000     # on/off setpoint 0.80 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    0   7.500   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 1.50000     # on/off setpoint 0.80 direct action ON fraction 1.500.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    0   7.500   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 1.50000     # on/off setpoint 0.80 direct action ON fraction 1.500.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop   7 mix_to_ash_ctm
   -4    9    1    2        # senses node (9) off_ash_ctm, contaminant: CO2
   -3   29    0             # actuates flow connection:  29 mix_ctm - off_ash_ctm via GrMEI09:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  14.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
   41    1   0.000   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop   8 mix_to_2n_ctm
   -4   10    0    0        # senses node (10) off_2n_ctm
   -3   33    0             # actuates flow connection:  33 mix_ctm - off_2n_ctm via GrMEI10:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  14.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
   41    1   0.000   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop   9 mix_to_bc_ho
   -4   15    0    0        # senses node (15) off_bc_ho
   -3   40    0             # actuates flow connection:  40 mix_high - off_bc_ho via GrMEI15:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    2   7.500   6.     # type (contam conc > flow), law (low/default/mid/hi), start@
  0.80000 1.00000 1.40000 0.50000 1.50000 2.00000  # range setpoints: low 0.80 mid 1.00 high 1.40 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    2   7.500   6.     # type (contam conc > flow), law (low/default/mid/hi), start@
  0.80000 1.00000 1.40000 0.50000 1.50000 2.00000  # range setpoints: low 0.80 mid 1.00 high 1.40 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 0.10000     # on/off setpoint 0.80 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    2   7.500   6.     # type (contam conc > flow), law (low/default/mid/hi), start@
  0.80000 1.00000 1.40000 0.50000 1.50000 2.00000  # range setpoints: low 0.80 mid 1.00 high 1.40 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.80000 1.00000 1.00000     # on/off setpoint 0.80 direct action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    2   7.500   6.     # type (contam conc > flow), law (low/default/mid/hi), start@
  0.80000 1.00000 1.40000 0.50000 1.50000 2.00000  # range setpoints: low 0.80 mid 1.00 high 1.40 actuation ranges: low (< low sp) 0.50 mid (>mid sp) 1.50 high (>high sp) 2.00.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop  10 mix_to_2n_ho
   -4   18    0    0        # senses node (18) off_2z_ho
   -3   52    0             # actuates flow connection:  52 mix_high - off_2z_ho via GrMEI18:040
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  14.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
   41    1   0.000   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
   41    0   0.000   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
   41    1   7.500   5.     # type (contam conc > flow), law (proportional + hysteresis), start@
  0.60000 1.00000 2.00000 400.00000 0.20000  # proportional + hysteresis: signal lower limit 0.60 valve lower limit (%) 1.0 signal upper limit 2.00 valve upper limit (%)400.0 dS 0.20.
   41    0  19.500   3.     # type (contam conc > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop  11 NV_ho_high_fac
   -4   16    0    0        # senses node (16) off_nat_vnt
   -3   58    0             # actuates flow connection:  58 BW-Cr16:009 - off_nat_vnt via NV_ho_upper
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop  12 NO_ho_low_fac
   -4   16    0    0        # senses node (16) off_nat_vnt
   -3   59    0             # actuates flow connection:  59 BW-Cr16:009 - off_nat_vnt via NV_ho_low
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop  13 NV_looc_high_fac
   -4   17    0    0        # senses node (17) off_2z_nv
   -3   60    0             # actuates flow connection:  60 BW-Cr17:009 - off_2z_nv via NV_lo_high
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
*loop  14 NV_loocc_low_fac
   -4   17    0    0        # senses node (17) off_2z_nv
   -3   61    0             # actuates flow connection:  61 BW-Cr17:009 - off_2z_nv via NV_lo_low
    0                       # day types follow calendar  6
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in saturday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  14.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in sunday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in holiday
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 1.00000 0.10000     # on/off setpoint 0.00 direct action ON fraction 0.100.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in winter_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1  365    3             # valid Sat-01-Jan - Sat-31-Dec, periods in summer_wkd
    1    0   0.000   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
    1    1   7.500   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  21.00000 2.00000 28.00000 40.00000 0.50000  # proportional + hysteresis: signal lower limit 21.00 valve lower limit (%) 2.0 signal upper limit 28.00 valve upper limit (%) 40.0 dS 0.50.
    1    0  19.500   3.     # type (dry bulb > flow), law (on / off), start@
0.00000 -1.00000 1.00000    # on/off setpoint 0.00 inverse action ON fraction 1.000.
