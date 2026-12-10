*Geometry 1.1,GEN,Above_RI                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:41 2024
Zone above the Right Isle which has the floor grilles
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  1.40000  2.40000  2.00000
*vertex  2.40000  2.40000  2.00000
*vertex  2.40000  7.20000  2.00000
*vertex  1.40000  7.20000  2.00000
*vertex  1.40000  2.40000  2.85000              #   5
*vertex  2.40000  2.40000  2.85000
*vertex  2.40000  7.20000  2.85000
*vertex  1.40000  7.20000  2.85000
*vertex  1.70000  2.70000  2.00000
*vertex  2.10000  2.70000  2.00000              #  10
*vertex  2.10000  3.00000  2.00000
*vertex  1.70000  3.00000  2.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,10,1,9,10,11,12,9,1,4,3,2
*edges,4,10,9,12,11
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Ab_Entry_wal ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      006    004  #   1 to Above_RI_wal:Above_Entry
*surf Ab_PSU_wall  ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      010    004  #   2 to Ab_RI_wall:Above_PSU
*surf Rear_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf Ab_Equ_wall  ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      008    002  #   4 to Ab_RI_wall:Above_Equip
*surf Roof         ,CEIL    ,-            ,-        ,-        ,BSC_Roof                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Base-6       ,FLOR    ,opening      ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      005    003  #   6 to Top-5:Right_Isle
*surf opening      ,FLOR    ,Base-6       ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      005    027  #   7 to opening:Right_Isle
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     4.80 0                      # zone base list
