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
    1  365  # valid Sat-01-Jan - Sun-31-Dec
     1  # No. of periods in day
    0    6   0.000  # ctl type, law (flux zone/plant), start @
      7.  # No. of data items
  6.000 1.000 1.000 99000.000 99000.000 8.000 1.000
# Function:Zone links
 1
* Plant
no plant control description supplied
   2  # No. of loops
* Control loops
# senses var in compt.  7:off_HCoil @ node no.  1
   -1    7    1    0  # sensor 
# plant component   2:E_heat_coil @ node no.  1
   -1    2    1    0  # actuator 
    1 # No. day types
    1  365  # valid Sat-01-Jan - Sun-31-Dec
     1  # No. of periods in day
    0    1   0.000  # ctl type, law (PID flux control.), start @
      7.  # No. of data items
  1.00000 85000.00000 0.00000 25.00000 10.00000 1.00000 500.00000
* Control loops
# senses var in compt.  6:J_exit_duct @ node no.  1
   -1    6    1    0  # sensor 
# plant component   4:G_humidifier @ node no.  1
   -1    4    1    0  # actuator 
    1 # No. day types
    1  365  # valid Sat-01-Jan - Sun-31-Dec
     1  # No. of periods in day
    7    2   0.000  # ctl type, law (PID flow control.), start @
      7.  # No. of data items
  1.00000 0.030000 0.00000 0.06150 0.04000 1.00000 45.00000
