*Geometry 1.1,GEN,bin_c                         #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:40:05 2024
bin_c describes a...
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  6.00000  7.00000  0.00000
*vertex  4.50000  7.00000  0.00000
*vertex  4.50000  5.50000  0.00000
*vertex  6.00000  5.50000  0.00000
*vertex  6.00000  7.00000  2.20000              #   5
*vertex  4.50000  7.00000  2.20000
*vertex  4.50000  5.50000  2.20000
*vertex  6.00000  5.50000  2.20000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,4,4,3,2,1
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf north        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf porch        ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf stairs       ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,ANOTHER      002    001  #   3 to bin_c:stairs
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf bathrm       ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      006    007  #   5 to bin_c:bathrm
*surf floor        ,FLOR    ,-            ,-        ,-        ,grnd_floor               ,OPAQUE           ,GROUND        -3    000  #   6 ||< 3D ground model
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     2.25 0                      # zone base list
