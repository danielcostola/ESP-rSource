*Geometry 1.1,GEN,hvac                          #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:56 2024
hvac describes mixing box with optional tempering
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  2.00000  7.40000  1.00000
*vertex  1.00000  7.40000  1.00000
*vertex  1.00000  7.70000  1.00000
*vertex  2.00000  7.70000  1.00000
*vertex  1.00000  7.40000  0.40000              #   5
*vertex  2.00000  7.40000  0.40000
*vertex  2.00000  7.70000  0.40000
*vertex  1.00000  7.70000  0.40000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,4,3
*edges,4,6,5,8,7
*edges,4,5,6,1,2
*edges,4,8,5,2,3
*edges,4,7,8,3,4                                #   5
*edges,4,7,4,1,6
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf to_hvac      ,CEIL    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      011    011  #   1 to to_hvac:HVAC_duct
*surf base         ,FLOR    ,-            ,GRILL    ,OPEN     ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf side_a       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf side_b       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf side_c       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf side_e       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   6 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 0 0.30 0                             # zone base
