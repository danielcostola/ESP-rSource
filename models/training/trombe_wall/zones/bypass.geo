*Geometry 1.1,GEN,bypass                        #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:57:20 2024
bypass describes a vertical air channel for circulation
# tag, X co-ord, Y co-ord, Z co-ord
*vertex -0.20000  1.00000  0.00000
*vertex  0.00000  1.00000  0.00000
*vertex  0.00000  1.20000  0.00000
*vertex -0.20000  1.20000  0.00000
*vertex -0.20000  1.00000  3.00000              #   5
*vertex  0.00000  1.00000  3.00000
*vertex  0.00000  1.20000  3.00000
*vertex -0.20000  1.20000  3.00000
*vertex  0.00000  1.00000  0.75000
*vertex  0.00000  1.20000  0.75000              #  10
*vertex  0.00000  1.00000  1.50000
*vertex  0.00000  1.20000  1.50000
*vertex  0.00000  1.00000  2.25000
*vertex  0.00000  1.20000  2.25000
# 
# tag, number of vertices followed by list of associated vert
*edges,7,1,2,9,11,13,6,5
*edges,7,3,4,8,7,14,12,10
*edges,4,4,1,5,8
*edges,4,5,6,7,8
*edges,4,1,4,3,2                                #   5
*edges,4,2,3,10,9
*edges,4,9,10,12,11
*edges,4,11,12,14,13
*edges,4,13,14,7,6
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf front        ,VERT    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf back         ,VERT    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,ADIABATIC    000    000  #   2 adiabatic
*surf left         ,VERT    ,-            ,F-FRAME  ,CRACK    ,insul_mtl_p              ,OPAQUE           ,ADIABATIC    000    000  #   3 adiabatic
*surf top          ,CEIL    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,ADIABATIC    000    000  #   4 adiabatic
*surf base         ,FLOR    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,ADIABATIC    000    000  #   5 adiabatic
*surf fict_low     ,VERT    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      001    004  #   6 to fict_left:trombe_low
*surf fict_mid     ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      002    004  #   7 to fict_left:trombe_mid
*surf fict_mid2    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      003    004  #   8 to fict_left:trombe_mid2
*surf fict_up      ,VERT    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      004    004  #   9 to fict_left:trombe_up
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 2 6 5,     0.19 0                    # zone base list
