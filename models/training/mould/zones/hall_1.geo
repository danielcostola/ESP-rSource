*Geometry 1.1,GEN,hall_1                        #  tag file-version, file-format, zone-name
*date Wed Sep 18 18:14:11 2024
hall_1 describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  1.50000  1.50000  0.00000
*vertex  3.00000  1.50000  0.00000
*vertex  3.00000  4.00000  0.00000
*vertex  1.50000  4.00000  0.00000
*vertex  1.50000  1.50000  2.20000              #   5
*vertex  3.00000  1.50000  2.20000
*vertex  3.00000  4.00000  2.20000
*vertex  1.50000  4.00000  2.20000
*vertex  1.50000  2.00000  2.20000
*vertex  3.00000  2.00000  2.20000              #  10
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,5,2,3,7,10,6
*edges,4,3,4,8,7
*edges,5,4,1,5,9,8
*edges,4,9,10,7,8                               #   5
*edges,4,4,3,2,1
*edges,4,5,6,10,9
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf door         ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf kitchen      ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      004    004  #   2 to hall:kitchen
*surf livroom      ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      005    007  #   3 to hall_1:liv_room
*surf stairs       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      002    002  #   4 to hall:stairs
*surf hall_2       ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      009    008  #   5 to hall1:hall_2
*surf floor        ,FLOR    ,-            ,-        ,-        ,grnd_floor               ,OPAQUE           ,GROUND       001    000  #   6 ground profile  1
*surf bathrm       ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      006    009  #   7 to hall_1:bathrm
# 
*insol 1 6 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     3.75 0                      # zone base list
