*Geometry 1.1,GEN,liv_room                      #  tag file-version, file-format, zone-name
*date Wed Sep 18 18:14:21 2024
liv_room describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  4.00000  0.00000
*vertex  6.00000  4.00000  0.00000
*vertex  6.00000  7.00000  0.00000
*vertex  0.00000  7.00000  0.00000
*vertex  0.00000  4.00000  2.20000              #   5
*vertex  6.00000  4.00000  2.20000
*vertex  6.00000  7.00000  2.20000
*vertex  0.00000  7.00000  2.20000
*vertex  1.50000  4.00000  2.20000
*vertex  1.50000  4.00000  0.00000              #  10
*vertex  3.00000  4.00000  0.00000
*vertex  3.00000  4.00000  2.20000
*vertex  5.00000  7.00000  0.80000
*vertex  3.00000  7.00000  0.80000
*vertex  3.00000  7.00000  2.00000              #  15
*vertex  5.00000  7.00000  2.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,10,9,5
*edges,4,2,3,7,6
*edges,10,3,4,8,7,3,13,16,15,14,13
*edges,4,4,1,5,8
*edges,6,5,9,12,6,7,8                           #   5
*edges,6,4,3,2,11,10,1
*edges,4,10,11,12,9
*edges,4,11,2,6,12
*edges,4,13,14,15,16
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf stairs       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      002    003  #   1 to livrm:stairs
*surf east_ext     ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf north_ext    ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf west_part    ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf north_beds   ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      010    011  #   5 to Surf-11:north_beds
*surf floor        ,FLOR    ,-            ,-        ,-        ,grnd_floor               ,OPAQUE           ,GROUND       001    000  #   6 ground profile  1
*surf hall_1       ,VERT    ,-            ,-        ,-        ,int_doors                ,OPAQUE           ,ANOTHER      003    003  #   7 to livroom:hall_1
*surf kitch        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      004    003  #   8 to liv_r:kitchen
*surf window       ,VERT    ,north_ext    ,-        ,-        ,single_glaz              ,SC_8985_04nb     ,EXTERIOR     000    000  #   9 external
# 
*insol 1 6 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    18.00 0                      # zone base list
