*Geometry 1.1,GEN,office                        #  tag file-version, file-format, zone-name
*date Tue Sep 17 10:59:44 2024
office describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  1.00000  5.00000  0.00000
*vertex  5.00000  5.00000  0.00000
*vertex  5.00000  9.00000  0.00000
*vertex  1.00000  9.00000  0.00000
*vertex  1.00000  5.00000  3.00000              #   5
*vertex  5.00000  5.00000  3.00000
*vertex  5.00000  9.00000  3.00000
*vertex  1.00000  9.00000  3.00000
*vertex  5.00000  6.00000  0.00000
*vertex  5.00000  7.00000  0.00000              #  10
*vertex  5.00000  7.00000  2.50000
*vertex  5.00000  6.00000  2.50000
*vertex  1.00000  8.00000  1.00000
*vertex  1.00000  6.00000  1.00000
*vertex  1.00000  6.00000  2.25000              #  15
*vertex  1.00000  8.00000  2.25000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,8,2,9,12,11,10,3,7,6
*edges,4,3,4,8,7
*edges,10,4,1,5,8,4,13,16,15,14,13
*edges,4,5,6,7,8                                #   5
*edges,6,1,4,3,10,9,2
*edges,4,9,10,11,12
*edges,4,13,14,15,16
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf part_b       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      001    006  #   1 to part_b:reception
*surf part_a       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      001    005  #   2 to part_a:reception
*surf North_w      ,VERT    ,-            ,-        ,-        ,extern_wall              ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf West_w       ,VERT    ,-            ,-        ,-        ,extern_wall              ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf Ceiling      ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      003    002  #   5 to Ceiling_o:roof_space
*surf Floor        ,FLOR    ,-            ,-        ,-        ,floor_1                  ,OPAQUE           ,GROUND       000    001  #   6 user def grnd profile  1
*surf door_a       ,VERT    ,part_a       ,-        ,-        ,door                     ,OPAQUE           ,ANOTHER      001    012  #   7 to door_a:reception
*surf west_glz     ,VERT    ,West_w       ,-        ,-        ,dbl_glz                  ,DCF7671_06nb     ,EXTERIOR     000    000  #   8 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    16.00 0                      # zone base list
