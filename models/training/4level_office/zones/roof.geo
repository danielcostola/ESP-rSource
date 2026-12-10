*Geometry 1.1,GEN,roof                          #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:43 2024
roof describes a low slope roof space
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  10.00000   8.00000  14.70000
*vertex  40.00000   8.00000  14.70000
*vertex  40.00000  26.00000  14.70000
*vertex  10.00000  26.00000  14.70000
*vertex  12.40000  16.00000  16.00000           #   5
*vertex  37.60000  16.00000  16.00000
*vertex  25.00000   8.00000  14.70000
*vertex   9.40000   7.40000  14.70000
*vertex   9.40000  26.60000  14.70000
*vertex  40.60000  26.60000  14.70000           #  10
*vertex  40.60000   7.40000  14.70000
*vertex  40.00000  16.00000  14.70000
*vertex  29.00000  20.00000  14.70000
*vertex  29.00000  14.00000  14.70000
*vertex  25.00000  14.00000  14.70000           #  15
*vertex  21.00000  14.00000  14.70000
*vertex  21.00000  20.00000  14.70000
*vertex  25.00000  20.00000  14.70000
*vertex  25.00000  26.00000  14.70000
*vertex  10.00000  16.00000  14.70000           #  20
# 
# tag, number of vertices followed by list of associated vert
*edges,4,8,11,6,5
*edges,3,11,10,6
*edges,4,10,9,5,6
*edges,3,9,8,5
*edges,8,11,8,9,4,20,1,7,2                      #   5
*edges,8,3,19,4,9,10,11,2,12
*edges,9,2,7,15,14,13,18,19,3,12
*edges,9,7,1,20,4,19,18,17,16,15
*edges,6,14,15,16,17,18,13
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf south        ,SLOP    ,-            ,-        ,-        ,roof                     ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf east         ,SLOP    ,-            ,-        ,-        ,roof                     ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf north        ,SLOP    ,-            ,-        ,-        ,roof                     ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf west         ,SLOP    ,-            ,-        ,-        ,roof                     ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf soffet_sw    ,FLOR    ,-            ,-        ,-        ,roof                     ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf soffet_ne    ,FLOR    ,-            ,-        ,-        ,roof                     ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf top          ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      005    006  #   7 to top:office_e_3
*surf top_w        ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      006    006  #   8 to top:office_w_3
*surf core_top     ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      010    007  #   9 to core_top:core_top
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 5 5 9 6 8 7,   599.04 0              # zone base list
