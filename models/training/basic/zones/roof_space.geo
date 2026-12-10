*Geometry 1.1,GEN,roof_space                    #  tag file-version, file-format, zone-name
*date Tue Sep 17 11:20:30 2024
roof_space describes a...
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  0.00000  3.00000
*vertex  9.00000  0.00000  3.00000
*vertex  9.00000  9.00000  3.00000
*vertex  0.00000  9.00000  3.00000
*vertex  5.00000  9.00000  3.00000              #   5
*vertex  0.00000  5.00000  3.00000
*vertex  9.00000  5.00000  4.50000
*vertex  9.00000  9.00000  4.50000
*vertex  5.00000  5.00000  3.00000
*vertex  9.00000  1.00000  3.00000              #  10
*vertex  1.00000  1.00000  3.00000
*vertex  1.00000  5.00000  3.00000
*vertex  1.00000  9.00000  3.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,6,12,9,5,3,10,11
*edges,4,13,5,9,12
*edges,3,1,2,7
*edges,5,2,10,3,8,7
*edges,5,3,5,13,4,8                             #   5
*edges,5,1,7,8,4,6
*edges,8,4,13,12,11,10,2,1,6
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Ceiling_r    ,FLOR    ,-            ,-        ,-        ,ceiling_rev              ,OPAQUE           ,ANOTHER      001    008  #   1 to ceiling:reception
*surf Ceiling_o    ,FLOR    ,-            ,-        ,-        ,ceiling_rev              ,OPAQUE           ,ANOTHER      002    005  #   2 to Ceiling:office
*surf s_roof       ,SLOP    ,-            ,-        ,-        ,roof_1                   ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf Fire_wall    ,VERT    ,-            ,-        ,-        ,extern_wall              ,OPAQUE           ,CONSTANT     012    000  #   4 constant @ 12dC &   0W rad
*surf North_wall   ,VERT    ,-            ,-        ,-        ,extern_wall              ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf w_roof       ,SLOP    ,-            ,-        ,-        ,roof_1                   ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf soffit       ,FLOR    ,-            ,-        ,-        ,ceiling_rev              ,OPAQUE           ,EXTERIOR     000    000  #   7 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 3 1 2 7,    81.00 0                  # zone base list
