*CONTROL
*cdoc UK_DE ASHP no Buffer
*building
*zdoc HEAT
*scope HEATCOOL    
   2                        # number of loops
*loop   1 bld_loop_01
    1    0    0    0        # senses dry bulb temperature in livdinkit.
   -2    1   70             # actuates mixed convective 70% /radiant flux in livdinkit.
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0    6   0.000   7.     # ctl type, law (flux zone/plant), start @, data items
  13.000 1.000 2.000 99000.000 99000.000 0.000 0.000  # plant/zone coupling: source plant component 13 plant component node 1 coupling type hrA(0s-0a) concurrent. Max heating 99000.00W max cooling 99000.00W. Extract plant component 0 and extract node 0.
*loop   2 bld_loop_02
    2    0    0    0        # senses dry bulb temperature in br12bthhall.
   -2    2   70             # actuates mixed convective 70% /radiant flux in br12bthhall.
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
    0    6   0.000   7.     # ctl type, law (flux zone/plant), start @, data items
  14.000 1.000 2.000 99000.000 99000.000 0.000 0.000  # plant/zone coupling: source plant component 14 plant component node 1 coupling type hrA(0s-0a) concurrent. Max heating 99000.00W max cooling 99000.00W. Extract plant component 0 and extract node 0.
# Function:Zone links
 1,2
*plant
*pdoc UK-DE: ASHP - No BufferTank
   4                        # number of loops
*loop   1 plant_loop_01
   -1    5    1    0    0  # senses var in compt.  5:DHW_tank @ node no.  1
   -1    1    1    0        # actuates plant component   1:boiler @ node no.  1
    1                       # all day types have same control
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    0   0.000   0.     # ctl type, law (period off), start @, data items
   12    8   6.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 55.00000 65.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 55.00C off setpt 65.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    0   9.000   0.     # ctl type, law (period off), start @, data items
   12    8  17.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 55.00000 65.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 55.00C off setpt 65.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    0  23.000   0.     # ctl type, law (period off), start @, data items
*loop   2 plant_loop_02
    1    0    0    0    0  # senses dry bulb temperature in livdinkit.
   -1    1    1    0        # actuates plant component   1:boiler @ node no.  1
    1                       # all day types have same control
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    0   0.000   0.     # ctl type, law (period off), start @, data items
   12    8   6.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 19.00000 23.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 19.00C off setpt 23.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    0   9.000   0.     # ctl type, law (period off), start @, data items
   12    8  17.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 19.00000 23.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 19.00C off setpt 23.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    0  23.000   0.     # ctl type, law (period off), start @, data items
*loop   3 plant_loop_03
   -1    5    1    0    0  # senses var in compt.  5:DHW_tank @ node no.  1
   -1    4    1    0        # actuates plant component   4:DHW_divert @ node no.  1
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    8   0.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 55.00000 65.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 55.00C off setpt 65.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
*loop   4 plant_loop_04
   -1    1    2    0    0  # senses var in compt.  1:boiler @ node no.  2
   -1    1    1    0        # actuates plant component   1:boiler @ node no.  1
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   41   14   0.000   7.     # ctl type, law (Multi-sensor), start @, data items
  1.00000 1.00000 2.00000 1.00000 0.00000 1.00000 0.00000  # not yet coded for system controls.
