*Geometry 1.1,GEN,tube_c                        #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:51:26 2024
tube_c is thye c section of the earth tube
# tag, X co-ord, Y co-ord, Z co-ord
*vertex -4.00000 -1.00000 -1.00000
*vertex -3.50000 -1.00000 -1.00000
*vertex -3.50000 -0.50000 -1.00000
*vertex  7.50000 -0.50000 -1.00000
*vertex  7.50000  1.50000 -1.00000              #   5
*vertex  3.50000  1.50000 -1.00000
*vertex  3.50000  1.00000 -1.00000
*vertex  7.00000  1.00000 -1.00000
*vertex  7.00000  0.00000 -1.00000
*vertex -4.00000  0.00000 -1.00000              #  10
*vertex -4.00000 -1.00000 -0.80000
*vertex -3.50000 -1.00000 -0.80000
*vertex -3.50000 -0.50000 -0.80000
*vertex  7.50000 -0.50000 -0.80000
*vertex  7.50000  1.50000 -0.80000              #  15
*vertex  3.50000  1.50000 -0.80000
*vertex  3.50000  1.00000 -0.80000
*vertex  7.00000  1.00000 -0.80000
*vertex  7.00000  0.00000 -0.80000
*vertex -4.00000  0.00000 -0.80000              #  20
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,12,11
*edges,4,2,3,13,12
*edges,4,3,4,14,13
*edges,4,4,5,15,14
*edges,4,5,6,16,15                              #   5
*edges,4,6,7,17,16
*edges,4,7,8,18,17
*edges,4,8,9,19,18
*edges,4,9,10,20,19
*edges,4,10,1,11,20                             #  10
*edges,10,11,12,13,14,15,16,17,18,19,20
*edges,10,1,10,9,8,7,6,5,4,3,2
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf inlet        ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,ANOTHER      005    007  #   1 to side_f:tube_b
*surf side_a       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   2 user def grnd profile  3
*surf side_b       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   3 user def grnd profile  3
*surf side_c       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   4 user def grnd profile  3
*surf side_d       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   5 user def grnd profile  3
*surf outlet       ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,GROUND       000    003  #   6 user def grnd profile  3
*surf side_e       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   7 user def grnd profile  3
*surf side_f       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   8 user def grnd profile  3
*surf side_g       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   9 user def grnd profile  3
*surf side_h       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #  10 user def grnd profile  3
*surf top          ,CEIL    ,-            ,-        ,-        ,earth_top                ,OPAQUE           ,EXTERIOR     000    000  #  11 external
*surf base         ,FLOR    ,-            ,-        ,-        ,below_tube               ,OPAQUE           ,GROUND       000    004  #  12 user def grnd profile  4
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 12,     8.50 0                     # zone base list
