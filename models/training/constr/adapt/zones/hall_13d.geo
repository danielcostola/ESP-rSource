*Geometry 1.1,GEN,hall_1                        #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:40:22 2024
hall_1 is a space adjacent to the ground level stairs
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  4.50000  5.50000  0.00000
*vertex  3.00000  5.50000  0.00000
*vertex  3.00000  3.00000  0.00000
*vertex  4.50000  3.00000  0.00000
*vertex  4.50000  5.50000  2.20000              #   5
*vertex  3.00000  5.50000  2.20000
*vertex  3.00000  3.00000  2.20000
*vertex  4.50000  3.00000  2.20000
*vertex  4.50000  5.00000  2.20000
*vertex  3.00000  5.00000  2.20000              #  10
*vertex  3.00000  4.00000  0.00000
*vertex  3.00000  4.00000  2.20000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,5,2,11,12,10,6
*edges,4,3,4,8,7
*edges,5,4,1,5,9,8
*edges,5,9,10,12,7,8                            #   5
*edges,5,4,3,11,2,1
*edges,4,5,6,10,9
*edges,4,11,3,7,12
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf door_ext     ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf kitchn       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      004    004  #   2 to hall1:kitchen
*surf door_living  ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      005    007  #   3 to door_hall1:liv_room
*surf stairs       ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      002    002  #   4 to hall1:stairs
*surf hall_2       ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      009    008  #   5 to hall1:hall_2
*surf floor        ,FLOR    ,-            ,-        ,-        ,grnd_floor               ,OPAQUE           ,GROUND        -3    000  #   6 ||< 3D ground model
*surf bathrm       ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      006    009  #   7 to hall_1:bathrm
*surf door_kitchn  ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      004    010  #   8 to door_hall1:kitchen
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     3.75 0                      # zone base list
