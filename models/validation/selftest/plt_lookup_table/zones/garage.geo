*Geometry 1.1,GEN,garage                        #  tag file-version, file-format, zone-name
*date Wed Jan 15 07:24:18 2025
garage describes the garage with slab on grade floor, exterior s
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   4.97000   6.79000   2.60000
*vertex  12.00000   6.79000   2.60000
*vertex  12.00000  12.20000   2.60000
*vertex   4.97000  12.20000   2.60000
*vertex   4.97000   6.79000   5.62000           #   5
*vertex  12.00000   6.79000   5.62000
*vertex  12.00000  12.20000   5.62000
*vertex   4.97000  12.20000   5.62000
*vertex  12.00000   7.07000   2.60000
*vertex  12.00000  11.95000   2.60000           #  10
*vertex  12.00000  11.95000   4.60000
*vertex  12.00000   7.07000   4.60000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,8,2,9,12,11,10,3,7,6
*edges,4,3,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,6,1,4,3,10,9,2
*edges,4,9,10,11,12
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf main_share   ,VERT    ,-            ,-        ,-        ,ccht_wall_r              ,OPAQUE           ,ANOTHER      002    016  #   1 to garage_in:main_second
*surf front_garage ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf side_wall    ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf garage_back  ,VERT    ,-            ,-        ,-        ,ccht_wall_r              ,OPAQUE           ,ANOTHER      002    017  #   4 to garage_back:main_second
*surf garage_ceiln ,CEIL    ,-            ,-        ,-        ,exp_flr_r                ,OPAQUE           ,ANOTHER      002    018  #   5 to garage_ceil:main_second
*surf slab-on-grad ,FLOR    ,-            ,-        ,-        ,slab_floor               ,OPAQUE           ,BASESIMP     028    100  #   6 BASESIMP config type  28
*surf garage_door  ,VERT    ,front_garage ,-        ,-        ,ext_doors                ,OPAQUE           ,EXTERIOR     000    000  #   7 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    38.03 0                      # zone base list
