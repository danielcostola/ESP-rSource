*CONTROL
*cdoc UK_DE ASHP + sol therm no Buffer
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
   7                        # number of loops
*loop   1 plant_loop_01
   -1    5    1    0    0  # senses var in compt.  5:DHW_tank @ node no.  1
   -1    1    2    0        # actuates plant component   1:mCHP @ node no.  2
    1                       # all day types have same control
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    8   0.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 5.00000 15.00000 0.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 5.00C off setpt 15.00C output @ hi 0.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    8   6.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 55.00000 65.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 55.00C off setpt 65.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    8   9.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 5.00000 15.00000 0.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 5.00C off setpt 15.00C output @ hi 0.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    8  17.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 55.00000 65.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 55.00C off setpt 65.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    8  23.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 5.00000 15.00000 0.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 5.00C off setpt 15.00C output @ hi 0.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
*loop   2 plant_loop_02
    1    0    0    0    0  # senses dry bulb temperature in livdinkit.
   -1    1    2    0        # actuates plant component   1:mCHP @ node no.  2
    1                       # all day types have same control
    1  365    5             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    8   0.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 1.00000 5.00000 0.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 1.00C off setpt 5.00C output @ hi 0.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    8   6.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 19.00000 23.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 19.00C off setpt 23.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    8   9.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 1.00000 5.00000 0.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 1.00C off setpt 5.00C output @ hi 0.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    8  17.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 19.00000 23.00000 1.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 19.00C off setpt 23.00C output @ hi 1.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
   12    8  23.000   7.     # ctl type, law (On-Off control.), start @, data items
  1.00000 1.00000 5.00000 0.00000 0.00000 0.00000 0.00000  # OnOff std mode 1.0 on setpt 1.00C off setpt 5.00C output @ hi 0.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
*loop   3 plant_loop_03
   -1    5    1    0    0  # senses var in compt.  5:DHW_tank @ node no.  1
   -1    4    1    0        # actuates plant component   4:DHW_divert @ node no.  1
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    3   0.000   5.     # ctl type, law (Prop numerical ctrl.), start @, data items
  0.00000 1.00000 65.00000 55.00000 0.00000  # Prop numerical max output 0.00 min output 1.00 upper setpoint 65.00 lower setpoint 55.00 DS to overcome hystersis 0.00.
*loop   4 plant_loop_04
    1    0    0    0    0  # senses dry bulb temperature in livdinkit.
   -1    8    1    0        # actuates plant component   8:radA_trv @ node no.  1
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    3   0.000   5.     # ctl type, law (Prop numerical ctrl.), start @, data items
  0.00000 0.25000 23.00000 19.00000 0.00000  # Prop numerical max output 0.00 min output 0.25 upper setpoint 23.00 lower setpoint 19.00 DS to overcome hystersis 0.00.
*loop   5 plant_loop_05
    2    0    0    0    0  # senses dry bulb temperature in br12bthhall.
   -1    9    1    0        # actuates plant component   9:radB_trv @ node no.  1
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    3   0.000   5.     # ctl type, law (Prop numerical ctrl.), start @, data items
  0.00000 1.00000 23.00000 19.00000 0.00000  # Prop numerical max output 0.00 min output 1.00 upper setpoint 23.00 lower setpoint 19.00 DS to overcome hystersis 0.00.
*loop   6 plant_loop_06
   -1    1    2    0    0  # senses var in compt.  1:mCHP @ node no.  2
   -1    1    2    0        # actuates plant component   1:mCHP @ node no.  2
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   41   14   0.000   7.     # ctl type, law (Multi-sensor), start @, data items
  1.00000 1.00000 2.00000 1.00000 0.00000 2.00000 0.00000  # not yet coded for system controls.
*loop   7 plant_loop_07
   -1   19    1    5    3  # sen var diff bet compt. 19:Collector_C @ node  1and compt  5:DHW_tank @ node  3
   -1   16    1    0        # actuates plant component  16:sol_pump @ node no.  1
    1                       # all day types have same control
    1  365    1             # valid Mon-01-Jan - Mon-31-Dec, periods in weekdays
   12    8   0.000   7.     # ctl type, law (On-Off control.), start @, data items
  -1.00000 5.00000 2.00000 0.00000 0.00000 0.00000 0.00000  # OnOff std mode -1.0 on setpt 5.00C off setpt 2.00C output @ hi 0.000 output @ lo 0.000 sensor lag 0.0s actuator lag 0.0s.
