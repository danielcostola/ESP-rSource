# geometry of zone_a defined in: ../zones/zone_a.geo
GEN  zone_a  zone_a describes a...  # type, name, descr
      14       8   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      0.00000     0.00000     0.00000  # vert   1
      1.00000     0.00000     0.00000  # vert   2
      1.00000     1.00000     0.00000  # vert   3
      0.00000     1.00000     0.00000  # vert   4
      0.00000     0.00000     1.00000  # vert   5
      1.00000     0.00000     1.00000  # vert   6
      1.00000     1.00000     1.00000  # vert   7
      0.00000     1.00000     1.00000  # vert   8
      1.00000     0.50000     0.00000  # vert   9
      1.00000     0.50000     1.00000  # vert  10
      0.14645     0.00000     0.14645  # vert  11
      0.85355     0.00000     0.14645  # vert  12
      0.85355     0.00000     0.85355  # vert  13
      0.14645     0.00000     0.85355  # vert  14
# no of vertices followed by list of associated vert
  10,  1,  2,  6,  5,  1, 11, 14, 13, 12, 11,
   4,  3,  7, 10,  9,
   4,  3,  4,  8,  7,
   4,  4,  1,  5,  8,
   5,  5,  6, 10,  7,  8,
   5,  1,  4,  3,  9,  2,
   4,  9, 10,  6,  2,
   4, 11, 12, 13, 14,
# unused index
 0,0,0,0,0,0,0,0
# surfaces indentation (m)
 0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00
    3   0   0   0    # default insolation distribution
# surface attributes follow: 
# id  surface      geom  loc/  construction environment
# no  name         type  posn  name         other side
  1, Surf-1        OPAQ  VERT  External     UNKNOWN        
  2, Surf-2        OPAQ  VERT  Internal_1al UNKNOWN        
  3, Surf-3        OPAQ  VERT  External     UNKNOWN        
  4, Surf-4        OPAQ  VERT  External     UNKNOWN        
  5, Surf-5        OPAQ  CEIL  ceiling      UNKNOWN        
  6, Surf-6        OPAQ  FLOR  int_floor    UNKNOWN        
  7, Surf-7        OPAQ  VERT  Internal_2al UNKNOWN        
  8, window1       TRAN  VERT  G3_1_glz1    UNKNOWN        
# base
  6  0  0  0  0  0     1.00 0
