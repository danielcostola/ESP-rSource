*Geometry 1.1,GEN,bed2                          #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:41:06 2024
bed2 is a south facing bedroom over the lounge
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  3.00000  3.00000  2.20000
*vertex  3.00000  4.00000  2.20000
*vertex  0.00000  4.00000  2.20000
*vertex  0.00000  0.00000  2.20000
*vertex  3.00000  0.00000  2.20000              #   5
*vertex  3.00000  3.00000  4.40000
*vertex  3.00000  4.00000  4.40000
*vertex  0.00000  4.00000  4.40000
*vertex  0.00000  0.00000  4.40000
*vertex  3.00000  0.00000  4.40000              #  10
*vertex  0.00000  3.00000  2.20000
*vertex  1.00000  0.00000  3.20000
*vertex  2.00000  0.00000  3.20000
*vertex  2.00000  0.00000  4.20000
*vertex  1.00000  0.00000  4.20000              #  15
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,7,6
*edges,4,2,3,8,7
*edges,5,3,11,4,9,8
*edges,10,4,5,10,9,4,12,15,14,13,12
*edges,4,5,1,6,10                               #   5
*edges,5,7,8,9,10,6
*edges,4,1,5,4,11
*edges,4,1,11,3,2
*edges,4,12,13,14,15
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf door_hall2   ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      009    009  #   1 to door_bed2:hall_2
*surf bed1         ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      007    003  #   2 to bed2:bed1
*surf west         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   3 identical environment
*surf south        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf bed3         ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      011    002  #   5 to bed2:bed3
*surf loft         ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      012    006  #   6 to bed2:loft
*surf living       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      005    005  #   7 to bed2:liv_room
*surf kitch        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      004    007  #   8 to bed2:kitchen
*surf window       ,VERT    ,south        ,-        ,-        ,dbl_glz                  ,DCF7365_10nb     ,EXTERIOR     000    000  #   9 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 2 7 8,    12.00 0                    # zone base list
