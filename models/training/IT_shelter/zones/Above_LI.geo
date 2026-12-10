*Geometry 1.1,GEN,Above_LI                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:31 2024
Above_LI describes a zone above the circulation area
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  2.40000  2.00000
*vertex  0.60000  2.40000  2.00000
*vertex  0.60000  7.20000  2.00000
*vertex  0.00000  7.20000  2.00000
*vertex  0.00000  2.40000  2.85000              #   5
*vertex  0.60000  2.40000  2.85000
*vertex  0.60000  7.20000  2.85000
*vertex  0.00000  7.20000  2.85000
*vertex  0.20000  6.20000  2.00000
*vertex  0.50000  6.20000  2.00000              #  10
*vertex  0.50000  5.90000  2.00000
*vertex  0.20000  5.90000  2.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,10,1,4,3,10,9,12,11,10,3,2
*edges,4,9,10,11,12
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Ab_Entry_wal ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      006    006  #   1 to Above_LI_wal:Above_Entry
*surf A_Eq_wall    ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      008    004  #   2 to Ab_LI_wall:Above_Equip
*surf Rear_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf Left_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf Roof         ,CEIL    ,-            ,-        ,-        ,BSC_Roof                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Base-6       ,FLOR    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      002    004  #   6 to Top-5:Left_Isle
*surf open_LI      ,FLOR    ,Base-6       ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      002    013  #   7 to open_LI:Left_Isle
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     2.88 0                      # zone base list
