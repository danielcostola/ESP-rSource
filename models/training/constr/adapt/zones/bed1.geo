*Geometry 1.1,GEN,bed1                          #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:54:14 2024
bed1 describes a 1st level north facing room
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  3.00000  7.00000  2.20000
*vertex  0.00000  7.00000  2.20000
*vertex  0.00000  4.00000  2.20000
*vertex  3.00000  4.00000  2.20000
*vertex  3.00000  7.00000  4.40000              #   5
*vertex  0.00000  7.00000  4.40000
*vertex  0.00000  4.00000  4.40000
*vertex  3.00000  4.00000  4.40000
*vertex  3.00000  5.00000  2.20000
*vertex  3.00000  5.00000  4.40000              #  10
*vertex  2.00000  7.00000  3.00000
*vertex  0.80000  7.00000  3.00000
*vertex  0.80000  7.00000  4.00000
*vertex  2.00000  7.00000  4.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,2,6,5,1,11,14,13,12,11
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,9,1,5,10
*edges,5,5,6,7,8,10                             #   5
*edges,5,4,3,2,1,9
*edges,4,4,9,10,8
*edges,4,11,12,13,14
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf north        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf west         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf bed2         ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      010    002  #   3 to bed1:bed2
*surf bathrm       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      006    002  #   4 to bed1:bathrm
*surf loft         ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      012    007  #   5 to bed1:loft
*surf kitchn       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      004    005  #   6 to bed1:kitchen
*surf door_hall2   ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      009    002  #   7 to door_bed1:hall_2
*surf window       ,VERT    ,north        ,-        ,-        ,dbl_glz                  ,DCF7365_10nb     ,EXTERIOR     000    000  #   8 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     9.00 0                      # zone base list
