TM33 test regime
* Building
Controls specified for TM33 test G7 (heat to 21C, cooling to 25C, ideal convective.
   1  # No. of functions
* Control function
# senses the temperature of the current zone.
    0    0    0    0  # sensor data
# actuates air point of the current zone
    0    0    0  # actuator data
    1 # No. day types
    1  365  # valid Sat  1 Jan - Sun 31 Dec
     1  # No. of periods in day
    0    1   0.000  # ctl type, law (basic control), start @
      7.  # No. of data items
  10000.000 0.000 10000.000 0.000 21.000 25.000 0.000
# Function:Zone links
 1,1,1,1,1,1,1,1
