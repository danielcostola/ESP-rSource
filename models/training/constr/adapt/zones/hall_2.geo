*Geometry 1.1,GEN,hall_2                        #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:54:23 2024
hall_2 describes the upper level stair landing
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  4.50000  5.00000  2.20000
*vertex  3.00000  5.00000  2.20000
*vertex  3.00000  3.00000  2.20000
*vertex  6.00000  3.00000  2.20000
*vertex  6.00000  4.00000  2.20000              #   5
*vertex  4.50000  4.00000  2.20000
*vertex  4.50000  5.00000  4.40000
*vertex  3.00000  5.00000  4.40000
*vertex  3.00000  3.00000  4.40000
*vertex  6.00000  3.00000  4.40000              #  10
*vertex  6.00000  4.00000  4.40000
*vertex  4.50000  4.00000  4.40000
*vertex  3.00000  4.00000  2.20000
*vertex  3.00000  4.00000  4.40000
*vertex  4.50000  3.00000  2.20000              #  15
*vertex  4.00000  3.00000  2.20000
*vertex  4.00000  3.00000  4.40000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,8,7
*edges,4,2,13,14,8
*edges,5,16,15,4,10,17
*edges,4,4,5,11,10
*edges,4,5,6,12,11                              #   5
*edges,4,6,1,7,12
*edges,8,7,8,14,9,17,10,11,12
*edges,7,6,15,16,3,13,2,1
*edges,4,13,3,9,14
*edges,4,6,5,4,15                               #  10
*edges,4,3,16,17,9
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf door_bath    ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      006    010  #   1 to door_hall2:bathrm
*surf door_bed1    ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      007    007  #   2 to door_hall2:bed1
*surf bed3         ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      011    001  #   3 to hall2:bed3
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf w_heater_c   ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      008    002  #   5 to hall2:w_heat_c
*surf door_whc     ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      008    001  #   6 to door_hall2:w_heat_c
*surf ceiling      ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      012    008  #   7 to hall2:loft
*surf hall1        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      003    005  #   8 to hall_2:hall_1
*surf door_bed2    ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      010    001  #   9 to door_hall2:bed2
*surf stairs       ,FLOR    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      002    008  #  10 to hall2:stairs
*surf door_bed3    ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      011    008  #  11 to door_hall2:bed3
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 2 8 10,     4.50 0                   # zone base list
