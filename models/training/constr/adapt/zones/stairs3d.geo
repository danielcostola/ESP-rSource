*Geometry 1.1,GEN,stairs                        #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:40:13 2024
stairs describes a connecting zone
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  6.00000  5.50000  0.00000
*vertex  4.50000  5.50000  0.00000
*vertex  4.50000  3.00000  0.00000
*vertex  6.00000  3.00000  0.00000
*vertex  6.00000  5.50000  2.20000              #   5
*vertex  4.50000  5.50000  2.20000
*vertex  4.50000  3.00000  2.20000
*vertex  6.00000  3.00000  2.20000
*vertex  6.00000  4.00000  2.20000
*vertex  6.00000  5.00000  2.20000              #  10
*vertex  4.50000  5.00000  2.20000
*vertex  4.50000  4.00000  2.20000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,6,2,3,7,12,11,6
*edges,4,3,4,8,7
*edges,6,4,1,5,10,9,8
*edges,4,5,6,11,10                              #   5
*edges,4,4,3,2,1
*edges,4,10,11,12,9
*edges,4,9,12,7,8
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf bin_c        ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,ANOTHER      001    003  #   1 to stairs:bin_c
*surf hall1        ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      003    004  #   2 to stairs:hall_1
*surf livrm        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      005    001  #   3 to stairs:liv_room
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf bathrm       ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      006    008  #   5 to stairs:bathrm
*surf floor        ,FLOR    ,-            ,-        ,-        ,grnd_floor               ,OPAQUE           ,GROUND        -3    000  #   6 ||< 3D ground model
*surf w_heat_c     ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      008    006  #   7 to stairs:w_heat_c
*surf hall2        ,CEIL    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      009    010  #   8 to stairs:hall_2
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     3.75 0                      # zone base list
