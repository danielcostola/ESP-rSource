*Geometry 1.1,GEN,Above_PSU                     #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:46 2024
Zone above the power supply units
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  2.40000  2.40000  2.00000
*vertex  3.00000  2.40000  2.00000
*vertex  3.00000  7.20000  2.00000
*vertex  2.40000  7.20000  2.00000
*vertex  2.40000  2.40000  2.85000              #   5
*vertex  3.00000  2.40000  2.85000
*vertex  3.00000  7.20000  2.85000
*vertex  2.40000  7.20000  2.85000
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
*surf Ab_Entry_wal ,VERT    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      006    003  #   1 to Above_PSU_wa:Above_Entry
*surf Right_wall   ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf Rear_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf Ab_RI_wall   ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      009    002  #   4 to Ab_PSU_wall:Above_RI
*surf Roof         ,CEIL    ,-            ,-        ,-        ,BSC_Roof                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Base-6       ,FLOR    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      004    005  #   6 to psu_upper:PSU_Zone
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     2.88 0                      # zone base list
