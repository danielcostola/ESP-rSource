no overall control description supplied
* Plant
no plant control description supplied
   2  # No. of loops
* Control loops
#  senses var in compt.  4:off_C_coil @ node no.  1
  -1    4    1    0  # sensor 
#  plant component   1:A_cool_coil @ node no.  1
  -1    1    1    0  # actuator 
   1 # No. day types
   1  365  # valid Sat-01-Jan - Sun-31-Dec
     1  # No. of periods in day
    0    1   0.000  # ctl type, law (PID flux control.), start @
      7.  # No. of data items
  -1.00000 180000.00000 0.00000 11.50000 20.00000 1.00000 50.00000
* Control loops
# senses var in compt.  5:off_H_coil @ node no.  1
   -1    5    1    0  # sensor 
# plant component   2:B_heat_coil @ node no.  1
   -1    2    1    0  # actuator 
    1 # No. day types
    1  365  # valid Sat-01-Jan - Sun-31-Dec
     1  # No. of periods in day
    0    1   0.000  # ctl type, law (PID flux control.), start @
      7.  # No. of data items
  1.00000 34000.00000 0.00000 16.00000 10.0000 1.00000 500.000000
