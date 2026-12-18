# geometry of cube_3.2.4 defined in: ../zones/cube_3.2.4.geo
GEN  cube_3.2.4  cube_3.2.4 is a 1m cube for test G3.2.4 with multilayer wall  # type, name, descr
       8       6   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      2.00000     2.00000     1.00000  # vert   1
      3.00000     2.00000     1.00000  # vert   2
      3.00000     3.00000     1.00000  # vert   3
      2.00000     3.00000     1.00000  # vert   4
      2.00000     2.00000     2.00000  # vert   5
      3.00000     2.00000     2.00000  # vert   6
      3.00000     3.00000     2.00000  # vert   7
      2.00000     3.00000     2.00000  # vert   8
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
  1, south         OPAQ  VERT  G3_2_4       EXTERIOR       
  2, east          OPAQ  VERT  G3_2_4       EXTERIOR       
  3, north         OPAQ  VERT  G3_2_4       EXTERIOR       
  4, west          OPAQ  VERT  G3_2_4       EXTERIOR       
  5, top           OPAQ  CEIL  G3_2_4       EXTERIOR       
  6, base          OPAQ  FLOR  G3_2_4       EXTERIOR       
# base
  6  0  0  0  0  0     1.00 0
