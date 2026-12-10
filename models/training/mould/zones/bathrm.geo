*Geometry 1.1,GEN,bathrm                        #  tag file-version, file-format, zone-name
*date Wed Sep 18 18:14:27 2024
bathrm describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  0.00000  2.20000
*vertex  3.00000  0.00000  2.20000
*vertex  3.00000  2.00000  2.20000
*vertex  0.00000  2.00000  2.20000
*vertex  0.00000  0.00000  4.40000              #   5
*vertex  3.00000  0.00000  4.40000
*vertex  3.00000  2.00000  4.40000
*vertex  0.00000  2.00000  4.40000
*vertex  0.00000  1.50000  2.20000
*vertex  1.50000  1.50000  2.20000              #  10
*vertex  1.50000  0.00000  2.20000
*vertex  1.50000  2.00000  2.20000
*vertex  3.00000  1.50000  2.20000
*vertex  1.50000  2.00000  4.40000
*vertex  1.00000  0.00000  3.80000              #  15
*vertex  2.00000  0.00000  3.80000
*vertex  2.00000  0.00000  4.20000
*vertex  1.00000  0.00000  4.20000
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
*surf south_ext    ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf s_bed        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      007    004  #   2 to bathrm:bed_south
*surf wh_cup       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      008    004  #   3 to bathrm:w_heat_c
*surf west         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf roof         ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      011    001  #   5 to first:loft
*surf porch        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf bin_c        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      001    005  #   7 to ceiling:bin_c
*surf stairs       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      002    005  #   8 to bathrm:stairs
*surf hall_1       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      003    007  #   9 to bathrm:hall_1
*surf hall_2       ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      009    001  #  10 to bathrm:hall_2
*surf window       ,VERT    ,south_ext    ,-        ,-        ,single_glaz              ,SC_8985_04nb     ,EXTERIOR     000    000  #  11 external
# 
*insol 1 6 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 4 6 7 8 9,     6.00 0                # zone base list
