# geometry of T7a_conL_glA defined in: ../zones/T7a_conL_glA_lay.geo
GEN  T7a_conL_glA  T7a_conL_glA is test G7 left lightweight construction glazing A  # type, name, descr
      12       7   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
     16.00000     0.00000     0.00000  # vert   1
     19.00000     0.00000     0.00000  # vert   2
     19.00000     8.00000     0.00000  # vert   3
     16.00000     8.00000     0.00000  # vert   4
     16.00000     0.00000     2.70000  # vert   5
     19.00000     0.00000     2.70000  # vert   6
     19.00000     8.00000     2.70000  # vert   7
     16.00000     8.00000     2.70000  # vert   8
     16.50000     0.00000     0.20000  # vert   9
     18.50000     0.00000     0.20000  # vert  10
     18.50000     0.00000     2.45000  # vert  11
     16.50000     0.00000     2.45000  # vert  12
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
  2, Surf-2        OPAQ  VERT  Internal_1al T7b_conL_glA   
  3, Surf-3        OPAQ  VERT  External     EXTERIOR       
  4, Surf-4        OPAQ  VERT  External     EXTERIOR       
  5, Surf-5        OPAQ  CEIL  roof_2       EXTERIOR       
  6, Surf-6        OPAQ  FLOR  floor_2lay   GROUND         
  7, window        TRAN  VERT  dbl_glz_A    EXTERIOR       
# base
  6  0  0  0  0  0    24.00 0
