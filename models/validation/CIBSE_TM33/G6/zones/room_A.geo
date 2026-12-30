# geometry of room defined in: ../zones/room_A.geo
GEN  room  room of prEN 15255:2005 tested to app 4.A5 CIBSE guide A 2006  # type, name, descr
      12       7   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      0.00000     0.00000     0.00000  # vert   1
      3.60000     0.00000     0.00000  # vert   2
      3.60000     5.50000     0.00000  # vert   3
      0.00000     5.50000     0.00000  # vert   4
      0.00000     0.00000     2.80000  # vert   5
      3.60000     0.00000     2.80000  # vert   6
      3.60000     5.50000     2.80000  # vert   7
      0.00000     5.50000     2.80000  # vert   8
      0.30000     0.00000     0.23225  # vert   9
      3.30000     0.00000     0.23225  # vert  10
      3.30000     0.00000     2.56550  # vert  11
      0.30000     0.00000     2.56550  # vert  12
# no of vertices followed by list of associated vert
   4,  2,  3,  7,  6,
   4,  3,  4,  8,  7,
   4,  4,  1,  5,  8,
  10,  1,  2,  6,  5,  1,  9, 12, 11, 10,  9,
   4,  5,  6,  7,  8,
   4,  1,  4,  3,  2,
   4,  9, 10, 11, 12,
# unused index
 0,0,0,0,0,0,0
# surfaces indentation (m)
 0.00,0.00,0.00,0.00,0.00,0.00,0.00
    3   0   0   0    # default insolation distribution
# surface attributes follow: 
# id  surface      geom  loc/  construction environment
# no  name         type  posn  name         other side
  1, Surf-1        OPAQ  VERT  Internal_1al CONSTANT       
  2, Surf-2        OPAQ  VERT  Internal_1al CONSTANT       
  3, Surf-3        OPAQ  VERT  Internal_1al CONSTANT       
  4, Surf-4        OPAQ  VERT  External     EXTERIOR       
  5, Surf-5        OPAQ  CEIL  ceiling      CONSTANT       
  6, Surf-6        OPAQ  FLOR  int_floor    CONSTANT       
  7, surf-7        TRAN  VERT  G3_1_glz1    EXTERIOR       
# base
  6  0  0  0  0  0    19.80 0
