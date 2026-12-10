*Geometry 1.1,GEN,basement                      #  tag file-version, file-format, zone-name
*date Tue Jan 14 16:24:17 2025
simplified basement elevation
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   2.00000   0.00000   0.00000
*vertex  12.00000   0.00000   0.00000
*vertex   2.00000  12.20000   0.00000
*vertex   2.00000   0.00000   2.60000
*vertex  12.00000   0.00000   2.60000           #   5
*vertex   2.00000  12.20000   2.60000
*vertex   4.97000  12.20000   2.60000
*vertex   4.97000   6.79000   2.60000
*vertex  12.00000   6.79000   2.60000
*vertex   4.97000   6.79000   0.00000           #  10
*vertex  12.00000   6.79000   0.00000
*vertex   4.97000  12.20000   0.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,5,4
*edges,4,2,11,9,5
*edges,4,3,6,7,12
*edges,4,3,1,4,6
*edges,6,4,5,9,8,7,6                            #   5
*edges,6,1,3,12,10,11,2
*edges,4,12,7,8,10
*edges,4,11,10,8,9
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Surf-1       ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,BASESIMP     001    010  #   1 BASESIMP config type   1
*surf Surf-2       ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,BASESIMP     001    010  #   2 BASESIMP config type   1
*surf Surf-5       ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,BASESIMP     001    010  #   3 BASESIMP config type   1
*surf Surf-6       ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,BASESIMP     001    010  #   4 BASESIMP config type   1
*surf to_upstairs  ,CEIL    ,-            ,-        ,-        ,floors_r                 ,OPAQUE           ,ANOTHER      002    006  #   5 to floor:main_second
*surf floor_slab   ,FLOR    ,-            ,-        ,-        ,slab_floor               ,OPAQUE           ,BASESIMP     001    040  #   6 BASESIMP config type   1
*surf Surf-7       ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,BASESIMP     001    010  #   7 BASESIMP config type   1
*surf Surf-8       ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,BASESIMP     001    010  #   8 BASESIMP config type   1
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    83.97 0                      # zone base list
