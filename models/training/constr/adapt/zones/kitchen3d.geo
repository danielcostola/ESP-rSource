*Geometry 1.1,GEN,kitchen                       #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:40:28 2024
kitchen describes a room adjacent to living and hall
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  3.00000  7.00000  0.00000
*vertex  0.00000  7.00000  0.00000
*vertex  0.00000  3.00000  0.00000
*vertex  3.00000  3.00000  0.00000
*vertex  3.00000  7.00000  2.20000              #   5
*vertex  0.00000  7.00000  2.20000
*vertex  0.00000  3.00000  2.20000
*vertex  3.00000  3.00000  2.20000
*vertex  3.00000  4.00000  2.20000
*vertex  0.00000  4.00000  2.20000              #  10
*vertex  3.00000  5.50000  2.20000
*vertex  3.00000  5.50000  0.00000
*vertex  2.00000  7.00000  0.80000
*vertex  0.80000  7.00000  0.80000
*vertex  0.80000  7.00000  2.00000              #  15
*vertex  2.00000  7.00000  2.00000
*vertex  3.00000  4.00000  0.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,2,6,5,1,13,16,15,14,13
*edges,5,2,3,7,10,6
*edges,4,3,4,8,7
*edges,4,17,12,11,9
*edges,5,5,6,10,9,11                            #   5
*edges,6,4,3,2,1,12,17
*edges,4,9,10,7,8
*edges,4,12,1,5,11
*edges,4,13,14,15,16
*edges,4,4,17,9,8                               #  10
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf north        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf west         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf living       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      005    008  #   3 to kitch:liv_room
*surf hall1        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      003    002  #   4 to kitchn:hall_1
*surf bed1         ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      007    006  #   5 to kitchn:bed1
*surf floor        ,FLOR    ,-            ,-        ,-        ,grnd_floor               ,OPAQUE           ,GROUND        -3    000  #   6 ||< 3D ground model
*surf bed2         ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      010    008  #   7 to kitch:bed2
*surf east         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf window       ,VERT    ,north        ,-        ,-        ,dbl_glz                  ,DCF7365_10nb     ,EXTERIOR     000    000  #   9 external
*surf door_hall1   ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      003    008  #  10 to door_kitchn:hall_1
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    12.00 0                      # zone base list
