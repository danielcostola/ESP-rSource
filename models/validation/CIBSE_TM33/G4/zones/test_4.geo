# geometry of test_4 defined in: ../zones/test_4.geo
GEN  test_4  test_4 is a room with large obstruction on the south side  # type, name, descr
       8       6   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      5.00000    20.00000     0.00000  # vert   1
     10.00000    20.00000     0.00000  # vert   2
     10.00000    22.00000     0.00000  # vert   3
      5.00000    22.00000     0.00000  # vert   4
      5.00000    20.00000     5.00000  # vert   5
     10.00000    20.00000     5.00000  # vert   6
     10.00000    22.00000     5.00000  # vert   7
      5.00000    22.00000     5.00000  # vert   8
# no of vertices followed by list of associated vert
   4,  1,  2,  6,  5,
   4,  2,  3,  7,  6,
   4,  3,  4,  8,  7,
   4,  4,  1,  5,  8,
   4,  5,  6,  7,  8,
   4,  1,  4,  3,  2,
# unused index
 0,0,0,0,0,0
# surfaces indentation (m)
 0.00,0.00,0.00,0.00,0.00,0.00
    3   0   0   0    # default insolation distribution
# surface attributes follow: 
# id  surface      geom  loc/  construction environment
# no  name         type  posn  name         other side
  1, test          OPAQ  VERT  Type_n.1     EXTERIOR       
  2, right         OPAQ  VERT  Type_n.1     SIMILAR        
  3, back          OPAQ  VERT  Type_n.1     SIMILAR        
  4, left          OPAQ  VERT  Type_n.1     SIMILAR        
  5, top           OPAQ  CEIL  Type_n.1     SIMILAR        
  6, base          OPAQ  FLOR  floor_1      GROUND         
# base
  6  0  0  0  0  0    10.00 0
