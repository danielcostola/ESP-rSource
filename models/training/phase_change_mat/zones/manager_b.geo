*Geometry 1.1,GEN,manager_b                     #  tag file-version, file-format, zone-name
*date Wed Sep 18 09:02:13 2024
manager_b describes right office
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  6.10000  0.00000  0.00000
*vertex  3.10000  0.00000  0.00000
*vertex  3.10000  4.50000  0.00000
*vertex  4.90000  4.50000  0.00000
*vertex  6.10000  4.50000  0.00000              #   5
*vertex  6.10000  0.00000  3.00000
*vertex  3.10000  0.00000  3.00000
*vertex  3.10000  4.50000  3.00000
*vertex  4.90000  4.50000  3.00000
*vertex  6.10000  4.50000  3.00000              #  10
*vertex  6.10000  0.00000  0.90000
*vertex  3.10000  0.00000  0.90000
*vertex  5.10000  0.00000  0.90000
*vertex  4.10000  0.00000  0.90000
*vertex  6.00000  0.00000  1.00000              #  15
*vertex  3.20000  0.00000  1.00000
*vertex  3.20000  0.00000  2.90000
*vertex  6.00000  0.00000  2.90000
*vertex  3.20000  4.50000  0.10000
*vertex  4.80000  4.50000  0.10000              #  20
*vertex  4.80000  4.50000  2.90000
*vertex  3.20000  4.50000  2.90000
*vertex  5.70000  4.50000  0.00000
*vertex  5.70000  4.50000  3.00000
*vertex  6.10000  2.50000  0.00000              #  25
*vertex  6.10000  2.35000  0.00000
*vertex  6.10000  2.50000  3.00000
*vertex  6.10000  2.35000  3.00000
*vertex  4.90000  4.50000  2.90000
*vertex  5.70000  4.50000  2.90000              #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,5,3,2,12,7,8
*edges,11,4,3,19,20,21,22,19,3,8,9,29
*edges,4,23,4,29,30
*edges,4,25,5,10,27
*edges,8,7,6,28,27,10,24,9,8                    #   5
*edges,8,26,1,2,3,4,23,5,25
*edges,6,2,1,11,13,14,12
*edges,12,13,11,15,16,17,18,15,11,6,7,12,14
*edges,4,16,15,18,17
*edges,4,20,19,22,21                            #  10
*edges,7,5,23,30,29,9,24,10
*edges,4,26,25,27,28
*edges,5,1,26,28,6,11
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf pt_general   ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,ANOTHER      001    001  #   1 to pt_general:manager_a
*surf part_frame   ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,ANOTHER      003    010  #   2 to part_frameb:corridor
*surf door         ,VERT    ,-            ,-        ,-        ,door                     ,OPAQUE           ,ANOTHER      003    011  #   3 to door_b:corridor
*surf pt_other     ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,SIMILAR      000    000  #   4 identical environment
*surf ceiling      ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,SIMILAR      000    000  #   5 identical environment
*surf floor        ,FLOR    ,-            ,-        ,-        ,susp_flr_re              ,OPAQUE           ,SIMILAR      000    000  #   6 identical environment
*surf spandral     ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf frame        ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf glazing      ,VERT    ,frame        ,-        ,-        ,BGGG_2                   ,CFC2             ,EXTERIOR     000    000  #   9 external
*surf part_glaz    ,VERT    ,part_frame   ,-        ,-        ,dbl_glz                  ,DCF7671_06nb     ,ANOTHER      003    013  #  10 to part_glazb:corridor
*surf ptn_corid    ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,ANOTHER      003    012  #  11 to ptn_coridb:corridor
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
