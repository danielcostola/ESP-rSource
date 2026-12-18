# geometry of test_3 defined in: ../zones/test_3.geo
GEN  test_3  test_3 is a room with side fins and an overhang  # type, name, descr
      12       7   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
     14.00000     1.00000     0.00000  # vert   1
     18.00000     1.00000     0.00000  # vert   2
     18.00000     3.00000     0.00000  # vert   3
     14.00000     3.00000     0.00000  # vert   4
     14.00000     1.00000     3.00000  # vert   5
     18.00000     1.00000     3.00000  # vert   6
     18.00000     3.00000     3.00000  # vert   7
     14.00000     3.00000     3.00000  # vert   8
     15.00000     1.00000     0.50000  # vert   9
     17.00000     1.00000     0.50000  # vert  10
     17.00000     1.00000     2.50000  # vert  11
     15.00000     1.00000     2.50000  # vert  12
# no of vertices followed by list of associated vert
  10,  1,  2,  6,  5,  1,  9, 12, 11, 10,  9,
   4,  2,  3,  7,  6,
   4,  3,  4,  8,  7,
   4,  4,  1,  5,  8,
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
  1, south         OPAQ  VERT  Type_n.1     EXTERIOR       
  2, east          OPAQ  VERT  Type_n.1     SIMILAR        
  3, north         OPAQ  VERT  Type_n.1     SIMILAR        
  4, west          OPAQ  VERT  Type_n.1     SIMILAR        
  5, top           OPAQ  CEIL  ceiling      SIMILAR        
  6, base          OPAQ  FLOR  floor_1      GROUND         
  7, test          OPAQ  VERT  Type_n.1     EXTERIOR       
# base
  6  0  0  0  0  0     8.00 0
