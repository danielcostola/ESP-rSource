# geometry of room_3 defined in: ../zones/room_3.geo
GEN  room_3  room 3 with flow comp b3 & b4 to outside & d2 to room 4  # type, name, descr
      20       9   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      3.60000     0.00000     0.00000  # vert   1
      3.60000     5.50000     0.00000  # vert   2
      0.00000     5.50000     0.00000  # vert   3
      0.00000     0.00000     0.00000  # vert   4
      3.60000     0.00000     2.80000  # vert   5
      3.60000     5.50000     2.80000  # vert   6
      0.00000     5.50000     2.80000  # vert   7
      0.00000     0.00000     2.80000  # vert   8
      0.40000     0.00000     0.10000  # vert   9
      3.20000     0.00000     0.10000  # vert  10
      3.20000     0.00000     2.60000  # vert  11
      0.40000     0.00000     2.60000  # vert  12
      3.60000     2.00000     0.00000  # vert  13
      3.60000     2.80000     0.00000  # vert  14
      3.60000     2.80000     2.10000  # vert  15
      3.60000     2.00000     2.10000  # vert  16
      2.60000     5.50000     0.00000  # vert  17
      1.80000     5.50000     0.00000  # vert  18
      1.80000     5.50000     2.10000  # vert  19
      2.60000     5.50000     2.10000  # vert  20
# no of vertices followed by list of associated vert
   8,  1, 13, 16, 15, 14,  2,  6,  5,
   8,  2, 17, 20, 19, 18,  3,  7,  6,
   4,  3,  4,  8,  7,
  10,  4,  1,  5,  8,  4,  9, 12, 11, 10,  9,
   4,  5,  6,  7,  8,
   8,  1,  4,  3, 18, 17,  2, 14, 13,
   4,  9, 10, 11, 12,
   4, 13, 14, 15, 16,
   4, 17, 18, 19, 20,
# unused index
 0,0,0,0,0,0,0,0,0
# surfaces indentation (m)
 0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00
    3   0   0   0    # default insolation distribution
# surface attributes follow: 
# id  surface      geom  loc/  construction environment
# no  name         type  posn  name         other side
  1, partn_a       OPAQ  VERT  Internal_1   room_4         
  2, partn_b       OPAQ  VERT  Internal_1   room_1         
  3, west          OPAQ  VERT  External_z   EXTERIOR       
  4, ext_wall      OPAQ  VERT  External_z   EXTERIOR       
  5, Ceiling       OPAQ  CEIL  ceiling      SIMILAR        
  6, Floor         OPAQ  FLOR  int_floor    SIMILAR        
  7, window        TRAN  VERT  dbl_glz_z    EXTERIOR       
  8, door_d2       OPAQ  VERT  Internal_1   room_4         
  9, door_d1       OPAQ  VERT  Internal_1   room_1         
# base
  6  0  0  0  0  0    19.80
