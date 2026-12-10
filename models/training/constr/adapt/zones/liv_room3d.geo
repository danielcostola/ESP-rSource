*Geometry 1.1,GEN,liv_room                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:40:33 2024
liv_room is a ground level room adjacent to kitchen
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  6.00000  3.00000  0.00000
*vertex  0.00000  3.00000  0.00000
*vertex  0.00000  0.00000  0.00000
*vertex  6.00000  0.00000  0.00000
*vertex  6.00000  3.00000  2.20000              #   5
*vertex  0.00000  3.00000  2.20000
*vertex  0.00000  0.00000  2.20000
*vertex  6.00000  0.00000  2.20000
*vertex  4.50000  3.00000  2.20000
*vertex  4.50000  3.00000  0.00000              #  10
*vertex  3.00000  3.00000  0.00000
*vertex  3.00000  3.00000  2.20000
*vertex  0.50000  0.00000  0.80000
*vertex  2.50000  0.00000  0.80000
*vertex  2.50000  0.00000  2.00000              #  15
*vertex  0.50000  0.00000  2.00000
*vertex  3.00000  0.00000  2.20000
*vertex  3.00000  0.00000  0.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,10,9,5
*edges,4,2,3,7,6
*edges,10,3,18,17,7,3,13,16,15,14,13
*edges,4,4,1,5,8
*edges,4,12,6,7,17                              #   5
*edges,7,4,18,3,2,11,10,1
*edges,4,10,11,12,9
*edges,4,11,2,6,12
*edges,4,13,14,15,16
*edges,5,5,9,12,17,8                            #  10
*edges,4,18,4,8,17
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf stairs       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      002    003  #   1 to livrm:stairs
*surf west         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf south        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf bed2         ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      010    007  #   5 to living:bed2
*surf floor        ,FLOR    ,-            ,-        ,-        ,grnd_floor               ,OPAQUE           ,GROUND        -3    000  #   6 ||< 3D ground model
*surf door_hall1   ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      003    003  #   7 to door_living:hall_1
*surf kitch        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      004    003  #   8 to living:kitchen
*surf window       ,VERT    ,south        ,-        ,-        ,dbl_glz                  ,DCF7365_10nb     ,EXTERIOR     000    000  #   9 external
*surf bed3         ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      011    006  #  10 to living:bed3
*surf TIM          ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  11 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    18.00 0                      # zone base list
