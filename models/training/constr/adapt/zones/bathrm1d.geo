*Geometry 1.1,GEN,bathrm                        #  tag file-version, file-format, zone-name
*date Tue Sep 17 09:08:45 2024
bathrm represents the 1st level bathroom
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  6.00000  7.00000  2.20000
*vertex  3.00000  7.00000  2.20000
*vertex  3.00000  5.00000  2.20000
*vertex  6.00000  5.00000  2.20000
*vertex  6.00000  7.00000  4.40000              #   5
*vertex  3.00000  7.00000  4.40000
*vertex  3.00000  5.00000  4.40000
*vertex  6.00000  5.00000  4.40000
*vertex  6.00000  5.50000  2.20000
*vertex  4.50000  5.50000  2.20000              #  10
*vertex  4.50000  7.00000  2.20000
*vertex  4.50000  5.00000  2.20000
*vertex  3.00000  5.50000  2.20000
*vertex  4.50000  5.00000  4.40000
*vertex  5.00000  7.00000  3.80000              #  15
*vertex  4.00000  7.00000  3.80000
*vertex  4.00000  7.00000  4.20000
*vertex  5.00000  7.00000  4.20000
# 
# tag, number of vertices followed by list of associated vert
*edges,11,1,11,2,6,5,1,15,18,17,16,15
*edges,5,2,13,3,7,6
*edges,4,12,4,8,14
*edges,5,4,9,1,5,8
*edges,5,5,6,7,14,8                             #   5
*edges,4,13,2,11,10
*edges,4,1,9,10,11
*edges,4,9,4,12,10
*edges,4,3,13,10,12
*edges,4,3,12,14,7                              #  10
*edges,4,15,16,17,18
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf north        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf bed1         ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      007    004  #   2 to bathrm:bed1
*surf w_heat_c     ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      008    004  #   3 to bathrm:w_heat_c
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf loft         ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      012    001  #   5 to bathrm:loft
*surf porch        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf bin_c        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      001    005  #   7 to bathrm:bin_c
*surf stairs       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      002    005  #   8 to bathrm:stairs
*surf hall_1       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      003    007  #   9 to bathrm:hall_1
*surf door_hall2   ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      009    001  #  10 to door_bath:hall_2
*surf window       ,VERT    ,north        ,-        ,-        ,dbl_glz                  ,DCF7365_10nb     ,EXTERIOR     000    000  #  11 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 4 6 7 8 9,     6.00 0                # zone base list
