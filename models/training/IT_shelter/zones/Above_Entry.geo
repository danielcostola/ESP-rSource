*Geometry 1.1,GEN,Above_Entry                   #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:27 2024
Above_Entry describes the upper zone over the entrance
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  0.00000  2.00000
*vertex  3.00000  0.00000  2.00000
*vertex  3.00000  2.40000  2.00000
*vertex  2.40000  2.40000  2.00000
*vertex  1.40000  2.40000  2.00000              #   5
*vertex  0.60000  2.40000  2.00000
*vertex  0.00000  2.40000  2.00000
*vertex  0.00000  0.00000  2.85000
*vertex  3.00000  0.00000  2.85000
*vertex  3.00000  2.40000  2.85000              #  10
*vertex  2.40000  2.40000  2.85000
*vertex  1.40000  2.40000  2.85000
*vertex  0.60000  2.40000  2.85000
*vertex  0.00000  2.40000  2.85000
*vertex  1.30000  0.00000  2.40000              #  15
*vertex  1.70000  0.00000  2.40000
*vertex  1.70000  0.00000  2.70000
*vertex  1.30000  0.00000  2.70000
*vertex  1.30000  0.00000  2.00000
*vertex  1.30000  1.20000  2.00000              #  20
*vertex  1.70000  1.20000  2.00000
*vertex  1.70000  0.80000  2.00000
*vertex  1.30000  0.80000  2.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,11,1,19,15,18,17,16,15,19,2,9,8
*edges,4,2,3,10,9
*edges,4,3,4,11,10
*edges,4,4,5,12,11
*edges,4,5,6,13,12                              #   5
*edges,4,6,7,14,13
*edges,4,7,1,8,14
*edges,7,8,9,10,11,12,13,14
*edges,14,1,7,6,5,4,3,2,19,23,22,21,20,23,19
*edges,4,15,16,17,18                            #  10
*edges,4,20,21,22,23
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Front_wall   ,VERT    ,exh_grill    ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf Right_wall   ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf Above_PSU_wa ,VERT    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      010    001  #   3 to Ab_Entry_wal:Above_PSU
*surf Above_RI_wal ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      009    001  #   4 to Ab_Entry_wal:Above_RI
*surf Above_Eq_wal ,VERT    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      008    001  #   5 to Ab_Entry_wal:Above_Equip
*surf Above_LI_wal ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      007    001  #   6 to Ab_Entry_wal:Above_LI
*surf Left_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf Roof         ,CEIL    ,-            ,-        ,-        ,BSC_Roof                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf fict_horiz   ,FLOR    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      001    008  #   9 to Top-8:Entry_Area
*surf exh_grill    ,VERT    ,Front_wall   ,GRILL    ,OPEN     ,steel_gr_3mm             ,OPAQUE           ,EXTERIOR     000    000  #  10 external
*surf opening      ,FLOR    ,fict_horiz   ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      001    017  #  11 to opening:Entry_Area
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 9,     7.20 0                      # zone base list
