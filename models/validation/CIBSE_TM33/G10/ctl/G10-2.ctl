no overall control description supplied
* Building
no zone control description supplied
   1  # No. of functions
* Control function
# senses dry bulb temperature in zone.
    1    0    0    0  # sensor data
# actuates the air point in zone.
    1    0    0  # actuator data
    1 # No. day types
    1  365  # valid Sat-01-Jan - Sat-31-Dec
     1  # No. of periods in day
    0    1   0.000  # ctl type, law (basic control), start @
     11.  # No. of data items
  100000.000 0.000 100000.000 0.000 23.000 23.000 55.500 54.500 100.000 100.000 1.000
# Function:Zone links
 1
* Plant
no plant control description supplied
   3  # No. of loops
* Control loops
# senses var in compt. 10:off_CCoil @ node no.  1
   -1   10    1    0  # sensor 
# plant component   4:D_cool_coil @ node no.  1
   -1    4    1    0  # actuator 
    1 # No. day types
    1  365  # valid Sat-01-Jan - Sat-31-Dec
     1  # No. of periods in day
    0    1   0.000  # ctl type, law (PID flux control.), start @
      7.  # No. of data items
  -1.00000 180000.00000 0.00000 11.50000 20.00000 1.00000 50.00000
* Control loops
# senses var in compt. 11:off_HCoil @ node no.  1
   -1   11    1    0  # sensor 
# plant component   5:E_heat_coil @ node no.  1
   -1    5    1    0  # actuator 
    1 # No. day types
    1  365  # valid Sat-01-Jan - Sat-31-Dec
     1  # No. of periods in day
    0    1   0.000  # ctl type, law (PID flux control.), start @
      7.  # No. of data items
  1.00000 34000.00000 0.0000 16.00000 2.000000 1.00000 500.0000000
* Control loops
# senses var in compt.  1:A_frost_coil @ node no.  1
   -1    1    1    0  # sensor 
# plant component   3:C_ctl_damper @ node no.  1
   -1    3    1    0  # actuator 
    1 # No. day types
    1  365  # valid Sat-01-Jan - Sat-31-Dec
     1  # No. of periods in day
   13    9   0.000  # ctl type, law (Multi-sensor on-off.), start @
     11.  # No. of data items
  1.00000 0.00000 -1.00000 1.00000 1.00000 -1.00000 14.00000 1.00000 0.00000 0.00000 0.00000
