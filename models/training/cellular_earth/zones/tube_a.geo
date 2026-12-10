*Geometry 1.1,GEN,tube_a                        #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:51:17 2024
tube_a describes the a section of earth tube
# tag, X co-ord, Y co-ord, Z co-ord
*vertex -3.96110 -3.18252 -1.00000
*vertex  7.50000 -3.00000 -1.00000
*vertex  7.50000 -2.00000 -1.00000
*vertex  7.00000 -2.00000 -1.00000
*vertex  7.00000 -2.50000 -1.00000              #   5
*vertex -3.99333 -2.69990 -1.00000
*vertex -3.96110 -3.18252 -0.80000
*vertex  7.50000 -3.00000 -0.80000
*vertex  7.50000 -2.00000 -0.80000
*vertex  7.00000 -2.00000 -0.80000              #  10
*vertex  7.00000 -2.50000 -0.80000
*vertex -3.99333 -2.69990 -0.80000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,8,7
*edges,4,2,3,9,8
*edges,4,3,4,10,9
*edges,4,4,5,11,10
*edges,4,5,6,12,11                              #   5
*edges,4,6,1,7,12
*edges,6,7,8,9,10,11,12
*edges,6,1,6,5,4,3,2
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf side_a       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   1 user def grnd profile  3
*surf side_b       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   2 user def grnd profile  3
*surf side_c       ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,ANOTHER      005    001  #   3 to end_a:tube_b
*surf side_e       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   4 user def grnd profile  3
*surf side_f       ,VERT    ,-            ,-        ,-        ,earth_side               ,OPAQUE           ,GROUND       000    003  #   5 user def grnd profile  3
*surf side_g       ,VERT    ,-            ,GRILL    ,DUCT     ,earth_side               ,OPAQUE           ,GROUND       003    000  #   6 ground profile  3
*surf top          ,CEIL    ,-            ,-        ,-        ,earth_top                ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf base         ,FLOR    ,-            ,-        ,-        ,below_tube               ,OPAQUE           ,GROUND       000    004  #   8 user def grnd profile  4
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 8,     5.94 0                      # zone base list
