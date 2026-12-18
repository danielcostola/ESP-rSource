# geometry of room_1 defined in: ../zones/room_1.geo
GEN  room_1  room_1 with flow comp d1 to room 3, b1 & b2 to outside  # type, name, descr
      16       8   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      3.60000    11.00000     0.00000  # vert   1
      3.60000     5.50000     0.00000  # vert   2
      0.00000     5.50000     0.00000  # vert   3
      0.00000    11.00000     0.00000  # vert   4
      3.60000    11.00000     2.80000  # vert   5
      3.60000     5.50000     2.80000  # vert   6
      0.00000     5.50000     2.80000  # vert   7
      0.00000    11.00000     2.80000  # vert   8
      0.40000    11.00000     0.10000  # vert   9
      3.20000    11.00000     0.10000  # vert  10
      3.20000    11.00000     2.60000  # vert  11
      0.40000    11.00000     2.60000  # vert  12
      2.60000     5.50000     0.00000  # vert  13
      2.60000     5.50000     2.10000  # vert  14
      1.80000     5.50000     2.10000  # vert  15
      1.80000     5.50000     0.00000  # vert  16
# no of vertices followed by list of associated vert
   4,  2,  1,  5,  6,
   4,  4,  3,  7,  8,
  10,  1,  4,  9, 10, 11, 12,  9,  4,  8,  5,
   4,  6,  5,  8,  7,
   6,  4,  1,  2, 13, 16,  3,
   4, 10,  9, 12, 11,
   8, 13,  2,  6,  7,  3, 16, 15, 14,
   4, 16, 13, 14, 15,
# unused index
 0,0,0,0,0,0,0,0
# surfaces indentation (m)
 0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00
    3   0   0   0    # default insolation distribution
# surface attributes follow: 
# id  surface      geom  loc/  construction environment
# no  name         type  posn  name         other side
  1, partn_a       OPAQ  VERT  Internal_1   room_2         
  2, west          OPAQ  VERT  External_z   EXTERIOR       
  3, ext_wall      OPAQ  VERT  External_z   EXTERIOR       
  4, Ceiling       OPAQ  CEIL  ceiling      SIMILAR        
  5, Floor         OPAQ  FLOR  int_floor    SIMILAR        
  6, window        TRAN  VERT  dbl_glz_z    EXTERIOR       
  7, partn_b       OPAQ  VERT  Internal_1   room_3         
  8, door_d1       OPAQ  VERT  Internal_1   room_3         
# base
  5  0  0  0  0  0    19.80
