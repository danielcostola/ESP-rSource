*Geometry 1.1,GEN,tube_b                        #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:51:22 2024
tube_b is the b section of the earth tube
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  7.00000 -2.00000 -1.00000
*vertex  7.50000 -2.00000 -1.00000
*vertex  7.50000 -1.00000 -1.00000
*vertex  5.00000 -1.00000 -1.00000
*vertex  5.00000 -1.50000 -1.00000              #   5
*vertex -3.50000 -1.50000 -1.00000
*vertex -3.50000 -1.00000 -1.00000
*vertex -4.00000 -1.00000 -1.00000
*vertex -4.00000 -2.00000 -1.00000
*vertex  5.50000 -2.00000 -1.00000              #  10
*vertex  5.50000 -1.50000 -1.00000
*vertex  7.00000 -1.50000 -1.00000
*vertex  7.00000 -2.00000 -0.80000
*vertex  7.50000 -2.00000 -0.80000
*vertex  7.50000 -1.00000 -0.80000              #  15
*vertex  5.00000 -1.00000 -0.80000
*vertex  5.00000 -1.50000 -0.80000
*vertex -3.50000 -1.50000 -0.80000
*vertex -3.50000 -1.00000 -0.80000
*vertex -4.00000 -1.00000 -0.80000              #  20
*vertex -4.00000 -2.00000 -0.80000
*vertex  5.50000 -2.00000 -0.80000
*vertex  5.50000 -1.50000 -0.80000
*vertex  7.00000 -1.50000 -0.80000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,14,13
*edges,4,2,3,15,14
*edges,4,3,4,16,15
*edges,4,4,5,17,16
*edges,4,5,6,18,17                              #   5
*edges,4,6,7,19,18
*edges,4,7,8,20,19
*edges,4,8,9,21,20
*edges,4,9,10,22,21
*edges,4,10,11,23,22                            #  10
*edges,4,11,12,24,23
*edges,4,12,1,13,24
*edges,12,13,14,15,16,17,18,19,20,21,22,23,24
*edges,12,1,12,11,10,9,8,7,6,5,4,3,2
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf end_a        ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,ANOTHER      004    003  #   1 to side_c:tube_a
*surf side_a       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   2 user def grnd profile  3
*surf side_b       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   3 user def grnd profile  3
*surf side_c       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   4 user def grnd profile  3
*surf side_d       ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,GROUND       000    003  #   5 user def grnd profile  3
*surf side_e       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   6 user def grnd profile  3
*surf side_f       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,ANOTHER      006    001  #   7 to inlet:tube_c
*surf side_g       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   8 user def grnd profile  3
*surf side_h       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   9 user def grnd profile  3
*surf side_i       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #  10 user def grnd profile  3
*surf side_j       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #  11 user def grnd profile  3
*surf side_k       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #  12 user def grnd profile  3
*surf top          ,CEIL    ,-            ,-        ,-        ,earth_top                ,OPAQUE           ,EXTERIOR     000    000  #  13 external
*surf base         ,FLOR    ,-            ,-        ,-        ,below_tube               ,OPAQUE           ,GROUND       000    004  #  14 user def grnd profile  4
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 14,     6.50 0                     # zone base list
