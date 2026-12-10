*Geometry 1.1,GEN,w_heat_c                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:40:55 2024
w_heat_c describes the boiler space
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  4.50000  5.00000  2.20000
*vertex  4.50000  4.00000  2.20000
*vertex  6.00000  4.00000  2.20000
*vertex  6.00000  5.00000  2.20000
*vertex  4.50000  5.00000  4.40000              #   5
*vertex  4.50000  4.00000  4.40000
*vertex  6.00000  4.00000  4.40000
*vertex  6.00000  5.00000  4.40000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,4,4,3,2,1
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf door_hall2   ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      009    006  #   1 to door_whc:hall_2
*surf hall2        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      009    005  #   2 to w_heater_c:hall_2
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   3 identical environment
*surf bathrm       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      006    003  #   4 to w_heat_c:bathrm
*surf loft         ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      012    009  #   5 to w_heat_c:loft
*surf stairs       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      002    007  #   6 to w_heat_c:stairs
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     1.50 0                      # zone base list
