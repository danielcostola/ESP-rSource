*Geometry 1.1,GEN,bed3                          #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:54:41 2024
bed3 describes a...
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  6.00000  3.00000  2.20000
*vertex  3.00000  3.00000  2.20000
*vertex  3.00000  0.00000  2.20000
*vertex  6.00000  0.00000  2.20000
*vertex  6.00000  3.00000  4.40000              #   5
*vertex  3.00000  3.00000  4.40000
*vertex  3.00000  0.00000  4.40000
*vertex  6.00000  0.00000  4.40000
*vertex  4.00000  0.00000  3.20000
*vertex  5.00000  0.00000  3.20000              #  10
*vertex  5.00000  0.00000  4.20000
*vertex  4.00000  0.00000  4.20000
*vertex  4.00000  3.00000  2.20000
*vertex  4.00000  3.00000  4.40000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,13,14,5
*edges,4,2,3,7,6
*edges,10,3,4,8,7,3,9,12,11,10,9
*edges,4,4,1,5,8
*edges,5,5,14,6,7,8                             #   5
*edges,5,1,4,3,2,13
*edges,4,9,10,11,12
*edges,4,13,2,6,14
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf hall2        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      009    003  #   1 to bed3:hall_2
*surf bed2         ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      010    005  #   2 to bed3:bed2
*surf south        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf loft         ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      012    010  #   5 to bed3:loft
*surf living       ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      005    010  #   6 to bed3:liv_room
*surf window       ,VERT    ,south        ,-        ,-        ,dbl_glz                  ,DCF7365_10nb     ,EXTERIOR     000    000  #   7 external
*surf door_hall2   ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      009    011  #   8 to door_bed3:hall_2
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     9.00 0                      # zone base list
