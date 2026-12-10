*CONTROL
*cdoc no zone temperature controls only flow controls
*mass flow
*fdoc flow control applied to F4 hall to roof, F0 hall door & window, F1 hall window
   4                        # number of loops
*loop   1 flow_loop_01
   -4    1    0    0        # senses node (1) F4_hall
   -3    6    0             # actuates flow connection:   6 F4_hall - roof via atri-roof
    1                       # all day types have same control
    1  365    3             # valid Sun-01-Jan - Sun-31-Dec, periods in weekday
    1    0   0.000   2.     # type (dry bulb > flow), law (on / off), start@
100.00000 1.00000           # on/off setpoint 100.00 direct action ON fraction 0.000.
    1    1   6.000   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  24.00000 0.00000 32.00000 100.00000 0.00000  # proportional + hysteresis: signal lower limit 24.00 valve lower limit (%) 0.0 signal upper limit 32.00 valve upper limit (%)100.0 dS 0.00.
    1    0  22.000   2.     # type (dry bulb > flow), law (on / off), start@
100.00000 1.00000           # on/off setpoint 100.00 direct action ON fraction 0.000.
*loop   2 flow_loop_02
   -4    5    0    0        # senses node (5) F0_hall
   -3    5    0             # actuates flow connection:   5 ground - F0_hall via Door
    1                       # all day types have same control
    1  365    3             # valid Sun-01-Jan - Sun-31-Dec, periods in weekday
    1    0   0.000   2.     # type (dry bulb > flow), law (on / off), start@
100.00000 1.00000           # on/off setpoint 100.00 direct action ON fraction 0.000.
    1    1   6.000   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  24.00000 0.00000 32.00000 100.00000 0.00000  # proportional + hysteresis: signal lower limit 24.00 valve lower limit (%) 0.0 signal upper limit 32.00 valve upper limit (%)100.0 dS 0.00.
    1    0  22.000   2.     # type (dry bulb > flow), law (on / off), start@
100.00000 1.00000           # on/off setpoint 100.00 direct action ON fraction 0.000.
*loop   3 flow_loop_03
   -4    5    0    0        # senses node (5) F0_hall
   -3   18    0             # actuates flow connection:  18 F0_hall - F0_win via Window
    1                       # all day types have same control
    1  365    3             # valid Sun-01-Jan - Sun-31-Dec, periods in weekday
    1    0   0.000   2.     # type (dry bulb > flow), law (on / off), start@
100.00000 1.00000           # on/off setpoint 100.00 direct action ON fraction 0.000.
    1    1   8.000   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  28.00000 0.00000 32.00000 100.00000 0.00000  # proportional + hysteresis: signal lower limit 28.00 valve lower limit (%) 0.0 signal upper limit 32.00 valve upper limit (%)100.0 dS 0.00.
    1    0  19.000   2.     # type (dry bulb > flow), law (on / off), start@
100.00000 1.00000           # on/off setpoint 100.00 direct action ON fraction 0.000.
*loop   4 flow_loop_04
   -4    4    0    0        # senses node (4) F1_hall
   -3   19    0             # actuates flow connection:  19 F1_hall - F1_win via Window
    1                       # all day types have same control
    1  365    3             # valid Sun-01-Jan - Sun-31-Dec, periods in weekday
    1    0   0.000   2.     # type (dry bulb > flow), law (on / off), start@
100.00000 1.00000           # on/off setpoint 100.00 direct action ON fraction 0.000.
    1    1   8.000   5.     # type (dry bulb > flow), law (proportional + hysteresis), start@
  28.00000 0.00000 32.00000 100.00000 0.00000  # proportional + hysteresis: signal lower limit 28.00 valve lower limit (%) 0.0 signal upper limit 32.00 valve upper limit (%)100.0 dS 0.00.
    1    0  19.000   2.     # type (dry bulb > flow), law (on / off), start@
100.00000 1.00000           # on/off setpoint 100.00 direct action ON fraction 0.000.
