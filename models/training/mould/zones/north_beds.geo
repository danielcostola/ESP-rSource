*Geometry 1.1,GEN,north_beds                    #  tag file-version, file-format, zone-name
*date Wed Sep 18 18:14:47 2024
north_beds describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  4.00000  2.20000
*vertex  3.00000  4.00000  2.20000
*vertex  3.00000  3.00000  2.20000
*vertex  6.00000  3.00000  2.20000
*vertex  6.00000  7.00000  2.20000              #   5
*vertex  3.00000  7.00000  2.20000
*vertex  3.00000  4.50000  2.20000
*vertex  3.00000  7.00000  2.20000
*vertex  0.00000  7.00000  2.20000
*vertex  0.00000  4.00000  4.40000              #  10
*vertex  3.00000  4.00000  4.40000
*vertex  3.00000  3.00000  4.40000
*vertex  6.00000  3.00000  4.40000
*vertex  6.00000  7.00000  4.40000
*vertex  3.00000  7.00000  4.40000              #  15
*vertex  3.00000  4.50000  4.40000
*vertex  3.00000  7.00000  4.40000
*vertex  0.00000  7.00000  4.40000
*vertex  6.00000  4.00000  2.20000
*vertex  5.00000  7.00000  3.20000              #  20
*vertex  4.00000  7.00000  3.20000
*vertex  4.00000  7.00000  4.20000
*vertex  5.00000  7.00000  4.20000
*vertex  2.00000  7.00000  3.20000
*vertex  1.00000  7.00000  3.20000              #  25
*vertex  1.00000  7.00000  4.20000
*vertex  2.00000  7.00000  4.20000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,11,10
*edges,4,2,3,12,11
*edges,4,3,4,13,12
*edges,5,4,19,5,14,13
*edges,10,5,6,15,14,5,20,23,22,21,20            #   5
*edges,4,6,7,16,15
*edges,4,7,8,17,16
*edges,10,8,9,18,17,8,24,27,26,25,24
*edges,4,9,1,10,18
*edges,9,10,11,12,13,14,15,16,17,18             #  10
*edges,8,9,8,7,6,5,19,2,1
*edges,4,2,19,4,3
*edges,4,20,21,22,23
*edges,4,24,25,26,27
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf hall2        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      009    003  #   1 to north_beds:hall_2
*surf hall_2_2     ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      009    009  #   2 to north_beds:hall_2
*surf bed_s        ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      007    003  #   3 to north_bed:bed_south
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf north1       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Surf-6       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ADIABATIC    000    000  #   6 adiabatic
*surf Surf-7       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ADIABATIC    000    000  #   7 adiabatic
*surf north2       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   9 identical environment
*surf Surf-10      ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      011    006  #  10 to Loft_nbed:loft
*surf Surf-11      ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      005    005  #  11 to north_beds:liv_room
*surf kitch        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      004    007  #  12 to north_beds:kitchen
*surf window1      ,VERT    ,north1       ,-        ,-        ,single_glaz              ,SC_8985_04nb     ,EXTERIOR     000    000  #  13 external
*surf window2      ,VERT    ,north2       ,-        ,-        ,single_glaz              ,SC_8985_04nb     ,EXTERIOR     000    000  #  14 external
# 
*insol 1 11 0 0                                 # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 2 11 12,    21.00 0                  # zone base list
