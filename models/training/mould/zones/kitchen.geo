*Geometry 1.1,GEN,kitchen                       #  tag file-version, file-format, zone-name
*date Wed Sep 18 18:14:16 2024
kitchen describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  3.00000  0.00000  0.00000
*vertex  6.00000  0.00000  0.00000
*vertex  6.00000  4.00000  0.00000
*vertex  3.00000  4.00000  0.00000
*vertex  3.00000  0.00000  2.20000              #   5
*vertex  6.00000  0.00000  2.20000
*vertex  6.00000  4.00000  2.20000
*vertex  3.00000  4.00000  2.20000
*vertex  3.00000  3.00000  2.20000
*vertex  6.00000  3.00000  2.20000              #  10
*vertex  3.00000  1.50000  2.20000
*vertex  3.00000  1.50000  0.00000
*vertex  4.00000  0.00000  0.80000
*vertex  5.20000  0.00000  0.80000
*vertex  5.20000  0.00000  2.00000              #  15
*vertex  4.00000  0.00000  2.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,2,6,5,1,13,16,15,14,13
*edges,5,2,3,7,10,6
*edges,4,3,4,8,7
*edges,5,4,12,11,9,8
*edges,5,5,6,10,9,11                            #   5
*edges,5,4,3,2,1,12
*edges,4,9,10,7,8
*edges,4,12,1,5,11
*edges,4,13,14,15,16
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf south        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf east_part    ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf liv_r        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      005    008  #   3 to kitch:liv_room
*surf hall         ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      003    002  #   4 to kitchen:hall_1
*surf bed_1        ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      007    006  #   5 to floor:bed_south
*surf floor        ,FLOR    ,-            ,-        ,-        ,grnd_floor               ,OPAQUE           ,GROUND       001    000  #   6 ground profile  1
*surf north_beds   ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      010    012  #   7 to kitch:north_beds
*surf Ext          ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf window       ,VERT    ,south        ,-        ,-        ,single_glaz              ,SC_8985_04nb     ,EXTERIOR     000    000  #   9 external
# 
*insol 1 6 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    12.00 0                      # zone base list
