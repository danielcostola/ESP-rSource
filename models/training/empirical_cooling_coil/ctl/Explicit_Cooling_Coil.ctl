*CONTROL
*cdoc no overall control description supplied
*building
*zdoc no zone control description supplied
*scope HEATCOOL    
   1                        # number of loops
*loop   1 bld_loop_01
    0    0    0    0        # senses the temperature of the current zone.
    1    0    0             # actuates the air point in Test_Zone.
    1                       # all day types have same control
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    6   0.000   7.     # ctl type, law (flux zone/plant), start @, data items
  3.000 1.000 5.000 0.000 10000.000 4.000 1.000  # plant/zone coupling: source plant component 3 plant component node 1 coupling type mCp(0s-0a) concurrent. Max heating 0.00W max cooling 10000.00W. Extract plant component 4 and extract node 1.
# Function:Zone links
 1
*plant
*pdoc no plant control description supplied
   2                        # number of loops
*loop   1 plant_loop_01
    1    0    0    0    0  # senses dry bulb temperature in Test_Zone.
   -1    1    2    0        # actuates plant component   1:Moist_Air_Src @ node no.  2
    1                       # all day types have same control
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    8   0.000   7.     # ctl type, law (On-Off control.), start @, data items
  -1.00000 22.50000 21.50000 0.45300 0.00000 0.00000 0.00000  # OnOff std mode -1.0 on setpt 22.50C off setpt 21.50C output @ hi 0.456 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
*loop   2 plant_loop_02
    1    0    0    0    0  # senses dry bulb temperature in Test_Zone.
   -1    2    1    0        # actuates plant component   2:Cooling_Coil @ node no.  1
    1                       # all day types have same control
    1  365    1             # valid Sat-01-Jan - Sat-31-Dec, periods in weekdays
    0    8   0.000   7.     # ctl type, law (On-Off control.), start @, data items
  -1.00000 22.50000 21.50000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode -1.0 on setpt 22.50C off setpt 21.50C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
