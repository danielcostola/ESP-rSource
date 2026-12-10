*Geometry 1.1,GEN,bed_south                     #  tag file-version, file-format, zone-name
*date Wed Sep 18 18:14:32 2024
bed_south describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  3.00000  0.00000  2.20000
*vertex  6.00000  0.00000  2.20000
*vertex  6.00000  3.00000  2.20000
*vertex  3.00000  3.00000  2.20000
*vertex  3.00000  0.00000  4.40000              #   5
*vertex  6.00000  0.00000  4.40000
*vertex  6.00000  3.00000  4.40000
*vertex  3.00000  3.00000  4.40000
*vertex  3.00000  2.00000  2.20000
*vertex  3.00000  2.00000  4.40000              #  10
*vertex  4.00000  0.00000  3.00000
*vertex  5.20000  0.00000  3.00000
*vertex  5.20000  0.00000  4.00000
*vertex  4.00000  0.00000  4.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,2,6,5,1,11,14,13,12,11
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,9,1,5,10
*edges,5,5,6,7,8,10                             #   5
*edges,5,4,3,2,1,9
*edges,4,4,9,10,8
*edges,4,11,12,13,14
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf south        ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf east         ,VERT    ,-            ,-        ,-        ,ext_part                 ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf north_bed    ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      010    003  #   3 to bed_s:north_beds
*surf bathrm       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      006    002  #   4 to s_bed:bathrm
*surf roof         ,CEIL    ,-            ,-        ,-        ,loft_ceil                ,OPAQUE           ,ANOTHER      011    007  #   5 to Loft_sbed:loft
*surf floor        ,FLOR    ,-            ,-        ,-        ,upper_flor               ,OPAQUE           ,ANOTHER      004    005  #   6 to bed_1:kitchen
*surf hall_2       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      009    002  #   7 to south_beds:hall_2
*surf window       ,VERT    ,south        ,-        ,-        ,single_glaz              ,SC_8985_04nb     ,EXTERIOR     000    000  #   8 external
# 
*insol 1 6 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     9.00 0                      # zone base list
