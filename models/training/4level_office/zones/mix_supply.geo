*Geometry 1.1,GEN,mix_supply                    #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:57 2024
mix_supply describes a A/C supply mixing box
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   0.00000  14.00000   0.00000
*vertex   3.00000  14.00000   0.00000
*vertex   3.00000  17.00000   0.00000
*vertex   0.00000  17.00000   0.00000
*vertex   0.00000  14.00000   1.00000           #   5
*vertex   3.00000  14.00000   1.00000
*vertex   3.00000  17.00000   1.00000
*vertex   0.00000  17.00000   1.00000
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
*surf Surf-1       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf Surf-2       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf Surf-3       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf Surf-4       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf Surf-5       ,CEIL    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Surf-6       ,FLOR    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   6 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 5 6 0 0 0 7,     9.00 0              # zone base list
