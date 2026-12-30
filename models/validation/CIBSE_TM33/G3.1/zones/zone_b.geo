# geometry of zone_b defined in: ../zones/zone_b.geo
GEN  zone_b  zone_b describes a...  # type, name, descr
      14       8   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      1.00000     0.00000     0.00000  # vert   1
      2.00000     0.00000     0.00000  # vert   2
      2.00000     1.00000     0.00000  # vert   3
      1.00000     1.00000     0.00000  # vert   4
      1.00000     0.00000     1.00000  # vert   5
      2.00000     0.00000     1.00000  # vert   6
      2.00000     1.00000     1.00000  # vert   7
      1.00000     1.00000     1.00000  # vert   8
      1.00000     0.50000     0.00000  # vert   9
      1.00000     0.50000     1.00000  # vert  10
      1.14645     0.00000     0.14645  # vert  11
      1.85355     0.00000     0.14645  # vert  12
      1.85355     0.00000     0.85355  # vert  13
      1.14645     0.00000     0.85355  # vert  14
# no of vertices followed by list of associated vert
  10,  1,  2,  6,  5,  1, 11, 14, 13, 12, 11,
   4,  2,  3,  7,  6,
   4,  3,  4,  8,  7,
   5,  5,  6,  7,  8, 10,
   5,  1,  9,  4,  3,  2,
   4, 10,  9,  1,  5,
   4,  8,  4,  9, 10,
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
  2, Surf-2        OPAQ  VERT  External     UNKNOWN        
  3, Surf-3        OPAQ  VERT  External     UNKNOWN        
  4, Surf-5        OPAQ  CEIL  roof_1       UNKNOWN        
  5, Surf-6        OPAQ  FLOR  int_floor    UNKNOWN        
  6, Surf-7        OPAQ  VERT  Internal_2al UNKNOWN        
  7, int_wall1     OPAQ  VERT  Internal_1al UNKNOWN        
  8, window2       TRAN  VERT  G3_1_glz2    UNKNOWN        
# base
  5  0  0  0  0  0     1.00 0
