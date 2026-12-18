# geometry of T7b_conH_glA defined in: ../zones/T7b_conH_glA_lay.geo
GEN  T7b_conH_glA  T7b_conH_glA right heavyweight construction glazing A test G7  # type, name, descr
      12       7   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      3.00000     0.00000     0.00000  # vert   1
      6.00000     0.00000     0.00000  # vert   2
      6.00000     8.00000     0.00000  # vert   3
      3.00000     8.00000     0.00000  # vert   4
      3.00000     0.00000     2.70000  # vert   5
      6.00000     0.00000     2.70000  # vert   6
      6.00000     8.00000     2.70000  # vert   7
      3.00000     8.00000     2.70000  # vert   8
      3.50000     0.00000     0.20000  # vert   9
      5.50000     0.00000     0.20000  # vert  10
      5.50000     0.00000     2.45000  # vert  11
      3.50000     0.00000     2.45000  # vert  12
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
  1, Surf-1        OPAQ  VERT  External     EXTERIOR       
  2, Surf-2        OPAQ  VERT  External     EXTERIOR       
  3, Surf-3        OPAQ  VERT  External     EXTERIOR       
  4, Surf-4        OPAQ  VERT  Internal_2al T7a_conH_glA   
  5, Surf-5        OPAQ  CEIL  roof_1       EXTERIOR       
  6, Surf-6        OPAQ  FLOR  floor_1      GROUND         
  7, window        TRAN  VERT  dbl_glz_A    EXTERIOR       
# base
  6  0  0  0  0  0    24.00 0
