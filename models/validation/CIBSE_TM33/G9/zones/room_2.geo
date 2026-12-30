# geometry of room_2 defined in: ../zones/room_2.geo
GEN  room_2  room_2 with flow component r1 and b6  # type, name, descr
      12       7   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      7.20000    11.00000     0.00000  # vert   1
      7.20000     5.50000     0.00000  # vert   2
      3.60000     5.50000     0.00000  # vert   3
      3.60000    11.00000     0.00000  # vert   4
      7.20000    11.00000     2.80000  # vert   5
      7.20000     5.50000     2.80000  # vert   6
      3.60000     5.50000     2.80000  # vert   7
      3.60000    11.00000     2.80000  # vert   8
      4.00000    11.00000     0.10000  # vert   9
      6.80000    11.00000     0.10000  # vert  10
      6.80000    11.00000     2.60000  # vert  11
      4.00000    11.00000     2.60000  # vert  12
# no of vertices followed by list of associated vert
   4,  2,  1,  5,  6,
   4,  3,  2,  6,  7,
   4,  4,  3,  7,  8,
  10,  1,  4,  9, 10, 11, 12,  9,  4,  8,  5,
   4,  6,  5,  8,  7,
   4,  4,  1,  2,  3,
   4, 10,  9, 12, 11,
# unused index
 0,0,0,0,0,0,0
# surfaces indentation (m)
 0.00,0.00,0.00,0.00,0.00,0.00,0.00
    3   0   0   0    # default insolation distribution
# surface attributes follow: 
# id  surface      geom  loc/  construction environment
# no  name         type  posn  name         other side
  1, east          OPAQ  VERT  External_z   EXTERIOR       
  2, partn_b       OPAQ  VERT  Internal_1   room_4         
  3, partn_a       OPAQ  VERT  Internal_1   room_1         
  4, ext_wall      OPAQ  VERT  External_z   EXTERIOR       
  5, Ceiling       OPAQ  CEIL  ceiling      SIMILAR        
  6, Floor         OPAQ  FLOR  int_floor    SIMILAR        
  7, window        TRAN  VERT  dbl_glz_z    EXTERIOR       
# base
  6  0  0  0  0  0    19.80
