*Geometry 1.1,GEN,Above_Equip                   #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:36 2024
The zone above the telecom equipment
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.60000  2.40000  2.00000
*vertex  1.40000  2.40000  2.00000
*vertex  1.40000  7.20000  2.00000
*vertex  0.60000  7.20000  2.00000
*vertex  0.60000  2.40000  2.85000              #   5
*vertex  1.40000  2.40000  2.85000
*vertex  1.40000  7.20000  2.85000
*vertex  0.60000  7.20000  2.85000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,4,1,4,3,2
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Ab_Entry_wal ,VERT    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      006    005  #   1 to Above_Eq_wal:Above_Entry
*surf Ab_RI_wall   ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      009    004  #   2 to Ab_Equ_wall:Above_RI
*surf Rear_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf Ab_LI_wall   ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      007    002  #   4 to A_Eq_wall:Above_LI
*surf Roof         ,CEIL    ,-            ,-        ,-        ,BSC_Roof                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Base-6       ,FLOR    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    005  #   6 to rack_top:Equipment
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     3.84 0                      # zone base list
