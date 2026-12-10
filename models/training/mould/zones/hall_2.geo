*Geometry 1.1,GEN,hall_2                        #  tag file-version, file-format, zone-name
*date Wed Sep 18 18:14:42 2024
hall_2 describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  1.50000  2.00000  2.20000
*vertex  3.00000  2.00000  2.20000
*vertex  3.00000  4.00000  2.20000
*vertex  0.00000  4.00000  2.20000
*vertex  0.00000  3.00000  2.20000              #   5
*vertex  1.50000  3.00000  2.20000
*vertex  1.50000  2.00000  4.40000
*vertex  3.00000  2.00000  4.40000
*vertex  3.00000  4.00000  4.40000
*vertex  0.00000  4.00000  4.40000              #  10
*vertex  0.00000  3.00000  4.40000
*vertex  1.50000  3.00000  4.40000
*vertex  3.00000  3.00000  2.20000
*vertex  3.00000  3.00000  4.40000
*vertex  1.50000  4.00000  2.20000              #  15
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,8,7
*edges,4,2,13,14,8
*edges,5,3,15,4,10,9
*edges,4,4,5,11,10
*edges,4,5,6,12,11                              #   5
*edges,4,6,1,7,12
*edges,7,7,8,14,9,10,11,12
*edges,6,6,15,3,13,2,1
*edges,4,13,3,9,14
*edges,4,6,5,4,15                               #  10
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf bathrm       ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      006    010  #   1 to hall_2:bathrm
*surf south_beds   ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      007    007  #   2 to hall_2:bed_south
*surf north_beds   ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      010    001  #   3 to hall2:north_beds
*surf west         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf whc          ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      008    002  #   5 to hall2_2:w_heat_c
*surf whc2         ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      008    001  #   6 to hall2:w_heat_c
*surf ceiling      ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      011    008  #   7 to hall:loft
*surf hall1        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      003    005  #   8 to hall_2:hall_1
*surf north_beds   ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      010    002  #   9 to hall_2_2:north_beds
*surf stairs       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      002    008  #  10 to north_beds:stairs
# 
*insol 1 8 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 2 8 10,     4.50 0                   # zone base list
