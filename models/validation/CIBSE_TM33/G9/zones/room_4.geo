# geometry of room_4 defined in: ../zones/room_4.geo
GEN  room_4  room_4 has flow comp r2 via ceil, b5 to ext and d2 to room 3  # type, name, descr
      16       8   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      7.20000     0.00000     0.00000  # vert   1
      7.20000     5.50000     0.00000  # vert   2
      3.60000     5.50000     0.00000  # vert   3
      3.60000     0.00000     0.00000  # vert   4
      7.20000     0.00000     2.80000  # vert   5
      7.20000     5.50000     2.80000  # vert   6
      3.60000     5.50000     2.80000  # vert   7
      3.60000     0.00000     2.80000  # vert   8
      4.00000     0.00000     0.10000  # vert   9
      6.80000     0.00000     0.10000  # vert  10
      6.80000     0.00000     2.60000  # vert  11
      4.00000     0.00000     2.60000  # vert  12
      3.60000     2.00000     0.00000  # vert  13
      3.60000     2.00000     2.10000  # vert  14
      3.60000     2.80000     2.10000  # vert  15
      3.60000     2.80000     0.00000  # vert  16
# no of vertices followed by list of associated vert
   4,  1,  2,  6,  5,
   4,  2,  3,  7,  6,
  10,  4,  1,  5,  8,  4,  9, 12, 11, 10,  9,
   4,  5,  6,  7,  8,
   6,  1,  4, 13, 16,  3,  2,
   4,  9, 10, 11, 12,
   8, 13,  4,  8,  7,  3, 16, 15, 14,
   4, 16, 13, 14, 15,
# unused index
 0,0,0,0,0,0,0,0
# surfaces indentation (m)
 0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00
    3   0   0   0    # default insolation distribution
# surface attributes follow: 
# id  surface      geom  loc/  construction environment
# no  name         type  posn  name         other side
  1, east          OPAQ  VERT  External_z   EXTERIOR       
  2, partn_b       OPAQ  VERT  Internal_1   room_2         
  3, ext_wall      OPAQ  VERT  External_z   EXTERIOR       
  4, Ceiling       OPAQ  CEIL  ceiling      SIMILAR        
  5, Floor         OPAQ  FLOR  int_floor    SIMILAR        
  6, window        TRAN  VERT  dbl_glz_z    EXTERIOR       
  7, partn_a       OPAQ  VERT  Internal_1   room_3         
  8, door_d2       OPAQ  VERT  Internal_1   room_3         
# base
  5  0  0  0  0  0    19.80
