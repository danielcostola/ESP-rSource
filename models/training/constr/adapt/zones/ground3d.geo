*Geometry 1.1,GEN,ground                        #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:41:33 2024
ground describes a
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  -5.00000  -5.00000  -3.00000
*vertex  11.00000  -5.00000  -3.00000
*vertex  11.00000  12.00000  -3.00000
*vertex  -5.00000  12.00000  -3.00000
*vertex  -5.00000  -5.00000   0.00000           #   5
*vertex  11.00000  -5.00000   0.00000
*vertex  11.00000  12.00000   0.00000
*vertex  -5.00000  12.00000   0.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,4,1,4,3,2
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf south        ,VERT    ,-            ,-        ,-        ,fict_grnd                ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf east         ,VERT    ,-            ,-        ,-        ,fict_grnd                ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf north        ,VERT    ,-            ,-        ,-        ,fict_grnd                ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf west         ,VERT    ,-            ,-        ,-        ,fict_grnd                ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf top          ,CEIL    ,-            ,-        ,-        ,fict_grnd                ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf bottom       ,FLOR    ,-            ,-        ,-        ,fict_grnd                ,OPAQUE           ,EXTERIOR     000    000  #   6 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,   272.00 0                      # zone base list
