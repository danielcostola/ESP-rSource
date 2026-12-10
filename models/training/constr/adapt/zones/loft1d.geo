*Geometry 1.1,GEN,loft                          #  tag file-version, file-format, zone-name
*date Tue Sep 17 09:09:14 2024
loft is the roof space
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  6.00000  7.00000  4.40000
*vertex  0.00000  7.00000  4.40000
*vertex  0.00000  0.00000  4.40000
*vertex  6.00000  0.00000  4.40000
*vertex  6.00000  3.50000  6.20000              #   5
*vertex  0.00000  3.50000  6.20000
*vertex  6.00000  5.00000  4.40000
*vertex  3.00000  5.00000  4.40000
*vertex  3.00000  7.00000  4.40000
*vertex  0.00000  4.00000  4.40000              #  10
*vertex  3.00000  4.00000  4.40000
*vertex  3.00000  0.00000  4.40000
*vertex  6.00000  3.00000  4.40000
*vertex  3.00000  3.00000  4.40000
*vertex  6.00000  4.00000  4.40000              #  15
*vertex  4.50000  4.00000  4.40000
*vertex  4.50000  5.00000  4.40000
# 
# tag, number of vertices followed by list of associated vert
*edges,5,7,17,8,9,1
*edges,6,4,13,15,7,1,5
*edges,4,3,6,2,10
*edges,5,1,9,2,6,5
*edges,5,4,5,6,3,12                             #   5
*edges,5,3,10,11,14,12
*edges,5,9,8,11,10,2
*edges,7,13,14,11,8,17,16,15
*edges,4,7,15,16,17
*edges,4,12,14,13,4                             #  10
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf bathrm       ,FLOR    ,-            ,-        ,-        ,loft_floor               ,OPAQUE           ,ANOTHER      006    005  #   1 to loft:bathrm
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf west         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   3 identical environment
*surf north        ,SLOP    ,-            ,-        ,-        ,roof                     ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf south        ,SLOP    ,-            ,-        ,-        ,roof                     ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf bed2         ,FLOR    ,-            ,-        ,-        ,loft_floor               ,OPAQUE           ,ANOTHER      010    006  #   6 to loft:bed2
*surf bed1         ,FLOR    ,-            ,-        ,-        ,loft_floor               ,OPAQUE           ,ANOTHER      007    005  #   7 to loft:bed1
*surf hall2        ,FLOR    ,-            ,-        ,-        ,loft_floor               ,OPAQUE           ,ANOTHER      009    007  #   8 to ceiling:hall_2
*surf w_heat_c     ,FLOR    ,-            ,-        ,-        ,loft_floor               ,OPAQUE           ,ANOTHER      008    005  #   9 to loft:w_heat_c
*surf bed3         ,FLOR    ,-            ,-        ,-        ,loft_floor               ,OPAQUE           ,ANOTHER      011    005  #  10 to loft:bed3
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 4 1 6 7 8,    31.50 0                # zone base list
