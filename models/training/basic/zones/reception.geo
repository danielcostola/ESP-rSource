*Geometry 1.1,GEN,reception                     #  tag file-version, file-format, zone-name
*date Tue Sep 17 11:20:16 2024
reception describes a...
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  1.00000  1.00000  0.00000
*vertex  9.00000  1.00000  0.00000
*vertex  9.00000  4.50000  0.00000
*vertex  9.00000  9.00000  0.00000
*vertex  5.00000  9.00000  0.00000              #   5
*vertex  5.00000  5.00000  0.00000
*vertex  1.00000  5.00000  0.00000
*vertex  1.00000  1.00000  3.00000
*vertex  9.00000  1.00000  3.00000
*vertex  9.00000  4.50000  3.00000              #  10
*vertex  9.00000  9.00000  3.00000
*vertex  5.00000  9.00000  3.00000
*vertex  5.00000  5.00000  3.00000
*vertex  1.00000  5.00000  3.00000
*vertex  2.00000  1.00000  1.00000              #  15
*vertex  8.00000  1.00000  1.00000
*vertex  8.00000  1.00000  2.25000
*vertex  2.00000  1.00000  2.25000
*vertex  9.00000  5.00000  0.00000
*vertex  9.00000  6.00000  0.00000              #  20
*vertex  9.00000  6.00000  2.50000
*vertex  9.00000  5.00000  2.50000
*vertex  5.00000  7.00000  0.00000
*vertex  5.00000  6.00000  0.00000
*vertex  5.00000  6.00000  2.50000              #  25
*vertex  5.00000  7.00000  2.50000
*vertex  1.00000  3.00000  0.00000
*vertex  1.00000  2.00000  0.00000
*vertex  1.00000  2.00000  2.50000
*vertex  1.00000  3.00000  2.50000              #  30
*vertex  9.00000  2.00000  1.00000
*vertex  9.00000  4.00000  1.00000
*vertex  9.00000  4.00000  2.25000
*vertex  9.00000  2.00000  2.25000
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,2,9,8,1,15,18,17,16,15
*edges,10,2,3,10,9,2,31,34,33,32,31
*edges,8,3,19,22,21,20,4,11,10
*edges,4,4,5,12,11
*edges,8,5,23,26,25,24,6,13,12                  #   5
*edges,4,6,7,14,13
*edges,8,7,27,30,29,28,1,8,14
*edges,7,8,9,10,11,12,13,14
*edges,13,1,28,27,7,6,24,23,5,4,20,19,3,2
*edges,4,15,16,17,18                            #  10
*edges,4,19,20,21,22
*edges,4,23,24,25,26
*edges,4,27,28,29,30
*edges,4,31,32,33,34
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf south        ,VERT    ,-            ,-        ,-        ,extern_wall              ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf east         ,VERT    ,-            ,-        ,-        ,extern_wall              ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf pasg         ,VERT    ,-            ,-        ,-        ,gyp_blk_ptn              ,OPAQUE           ,SIMILAR      000    000  #   3 identical environment
*surf north        ,VERT    ,-            ,-        ,-        ,extern_wall              ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf part_a       ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,ANOTHER      002    002  #   5 to part_a:office
*surf part_b       ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,ANOTHER      002    001  #   6 to part_b:office
*surf west         ,VERT    ,-            ,-        ,-        ,extern_wall              ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf ceiling      ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      003    001  #   8 to Ceiling_r:roof_space
*surf floor        ,FLOR    ,-            ,-        ,-        ,floor_1                  ,OPAQUE           ,CONSTANT     020    000  #   9 constant @ 20dC &   0W rad
*surf glz_s        ,VERT    ,south        ,-        ,-        ,dbl_glz                  ,DCF7671_06nb     ,EXTERIOR     000    000  #  10 external
*surf door_p       ,VERT    ,pasg         ,-        ,-        ,door                     ,OPAQUE           ,SIMILAR      000    000  #  11 identical environment
*surf door_a       ,VERT    ,part_a       ,-        ,-        ,door                     ,OPAQUE           ,ANOTHER      002    007  #  12 to door_a:office
*surf door_w       ,VERT    ,west         ,-        ,-        ,door                     ,OPAQUE           ,EXTERIOR     000    000  #  13 external
*surf east_glz     ,VERT    ,east         ,-        ,-        ,dbl_glz                  ,DCF7671_06nb     ,EXTERIOR     000    000  #  14 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 9,    48.00 0                      # zone base list
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,-0.5000,-0.5000,2.0000,5.0000,1.0000,0.2000,0.00,1.00,new_blk NONE  # block   1
*end_block
