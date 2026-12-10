*Geometry 1.1,GEN,manager_a                     #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:51:00 2024
manager describes cellular office on left
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  0.00000  0.00000
*vertex  3.00000  0.00000  0.00000
*vertex  3.00000  4.50000  0.00000
*vertex  1.20000  4.50000  0.00000
*vertex  0.00000  4.50000  0.00000              #   5
*vertex  0.00000  0.00000  3.00000
*vertex  3.00000  0.00000  3.00000
*vertex  3.00000  4.50000  3.00000
*vertex  1.20000  4.50000  3.00000
*vertex  0.00000  4.50000  3.00000              #  10
*vertex  0.00000  0.00000  0.90000
*vertex  3.00000  0.00000  0.90000
*vertex  1.00000  0.00000  0.90000
*vertex  2.00000  0.00000  0.90000
*vertex  0.10000  0.00000  1.00000              #  15
*vertex  2.90000  0.00000  1.00000
*vertex  2.90000  0.00000  2.90000
*vertex  0.10000  0.00000  2.90000
*vertex  2.90000  4.50000  0.10000
*vertex  1.30000  4.50000  0.10000              #  20
*vertex  1.30000  4.50000  2.90000
*vertex  2.90000  4.50000  2.90000
*vertex  0.40000  4.50000  0.00000
*vertex  0.40000  4.50000  3.00000
*vertex  0.00000  2.50000  0.00000              #  25
*vertex  0.00000  2.35000  0.00000
*vertex  0.00000  2.50000  3.00000
*vertex  0.00000  2.35000  3.00000
*vertex  0.40000  4.50000  2.90000
*vertex  1.20000  4.50000  2.90000              #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,5,2,3,8,7,12
*edges,11,3,4,30,9,8,3,19,22,21,20,19
*edges,4,4,23,29,30
*edges,4,5,25,27,10
*edges,8,6,7,8,9,24,10,27,28                    #   5
*edges,8,1,26,25,5,23,4,3,2
*edges,6,1,2,12,14,13,11
*edges,12,11,13,14,12,7,6,11,15,18,17,16,15
*edges,4,15,16,17,18
*edges,4,19,20,21,22                            #  10
*edges,7,23,5,10,24,9,30,29
*edges,4,25,26,28,27
*edges,5,26,1,11,6,28
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf pt_general   ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,ANOTHER      002    001  #   1 to pt_general:manager_b
*surf part_frame   ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,ANOTHER      003    008  #   2 to part_frame:corridor
*surf door         ,VERT    ,-            ,-        ,-        ,door                     ,OPAQUE           ,ANOTHER      003    006  #   3 to door:corridor
*surf pt_other     ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf ceiling      ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,SIMILAR      000    000  #   5 identical environment
*surf floor        ,FLOR    ,-            ,-        ,-        ,susp_flr_re              ,OPAQUE           ,SIMILAR      000    000  #   6 identical environment
*surf spandral     ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf frame        ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf glazing      ,VERT    ,frame        ,-        ,-        ,dbl_glz                  ,DCF7671_06nb     ,EXTERIOR     000    000  #   9 external
*surf part_glaz    ,VERT    ,part_frame   ,-        ,-        ,dbl_glz                  ,DCF7671_06nb     ,ANOTHER      003    009  #  10 to part_glaz:corridor
*surf ptn_corid    ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,ANOTHER      003    007  #  11 to ptn_corid:corridor
*surf pt_other_a   ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,SIMILAR      000    000  #  12 identical environment
*surf pt_other_b   ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,SIMILAR      000    000  #  13 identical environment
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    13.50 0                      # zone base list
# 
# bridge: user fraction,loss% W/K, total loss W/K & total UA W/K
*bridge_start      0.000     0.000     2.080     0.000  k1 default
*bridge,wall-intermediate-floor,  3.000,  0.1400   2  # type length psi value assoc verts
1 2  # associated vertices
*bridge,wall-partition,  6.000,  0.1200   8  # type length psi value assoc verts
2 12 11 1 12 7 6 11  # associated vertices
*bridge,glass-frame,  9.400,  0.1000   8  # type length psi value assoc verts
15 16 16 17 17 18 18 15  # associated vertices
*end_bridge
