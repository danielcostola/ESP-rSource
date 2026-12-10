# geometry of Above_Entry defined in: ..\zones\Above_Entry.geo
GEN  Above_Entry  Above_Entry describes the upper zone over the entrance  # type, name, descr
      14       9   0.000    # vertices, surfaces, rotation angle
#  X co-ord, Y co-ord, Z co-ord
      0.00000     0.00000     2.00000  # vert   1
      3.00000     0.00000     2.00000  # vert   2
      3.00000     2.40000     2.00000  # vert   3
      2.40000     2.40000     2.00000  # vert   4
      1.40000     2.40000     2.00000  # vert   5
      0.60000     2.40000     2.00000  # vert   6
      0.00000     2.40000     2.00000  # vert   7
      0.00000     0.00000     2.85000  # vert   8
      3.00000     0.00000     2.85000  # vert   9
      3.00000     2.40000     2.85000  # vert  10
      2.40000     2.40000     2.85000  # vert  11
      1.40000     2.40000     2.85000  # vert  12
      0.60000     2.40000     2.85000  # vert  13
      0.00000     2.40000     2.85000  # vert  14
# no of vertices followed by list of associated vert
   4,  1,  2,  9,  8,
   4,  2,  3, 10,  9,
   4,  3,  4, 11, 10,
   4,  4,  5, 12, 11,
   4,  5,  6, 13, 12,
   4,  6,  7, 14, 13,
   4,  7,  1,  8, 14,
   7,  8,  9, 10, 11, 12, 13, 14,
   7,  1,  7,  6,  5,  4,  3,  2,
# unused index
 0,0,0,0,0,0,0,0,0
# surfaces indentation (m)
 0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00
    3   0   0   0    # default insolation distribution
# surface attributes follow: 
# id  surface      geom  loc/  construction environment
# no  name         type  posn  name         other side
  1, Front_wall    OPAQ  VERT  BSC_Ext_Wall EXTERIOR       
  2, Right_wall    OPAQ  VERT  BSC_Ext_Wall EXTERIOR       
  3, Above_PSU_wa  TRAN  VERT  fictitious   ANOTHER        
  4, Above_RI_wal  TRAN  VERT  fictitious   ANOTHER        
  5, Above_Eq_wal  TRAN  VERT  fictitious   ANOTHER        
  6, Above_LI_wal  TRAN  VERT  fictitious   ANOTHER        
  7, Left_wall     OPAQ  VERT  BSC_Ext_Wall EXTERIOR       
  8, Roof          OPAQ  CEIL  BSC_Roof     EXTERIOR       
  9, Base-9        TRAN  FLOR  fictitious   ANOTHER        
# base
  9  0  0  0  0  0     7.20 0
