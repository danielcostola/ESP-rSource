# geometry of test_1 defined in: ../zones/test_A.geo
GEN  test_1  test_1 - fan coil cooled space  # type, name, descr
      12       7   0.000    # vertices, surfaces, rotation angle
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
# no of vertices followed by list of associated vert
   4,  1,  2,  6,  5,
   4,  2,  3,  7,  6,
   4,  3,  4,  8,  7,
  10,  4,  1,  5,  8,  4,  9, 12, 11, 10,  9,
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
  1, South         OPAQ  VERT  Internal_1   SIMILAR        
  2, East          OPAQ  VERT  Internal_1   SIMILAR        
  3, North         OPAQ  VERT  Internal_1   SIMILAR        
  4, West          OPAQ  VERT  External_z   EXTERIOR       
  5, Ceiling       OPAQ  CEIL  ceiling      SIMILAR        
  6, Floor         OPAQ  FLOR  int_floor    SIMILAR        
  7, window        TRAN  VERT  dbl_glz_z    EXTERIOR       
# base
  6  0  0  0  0  0    19.80
