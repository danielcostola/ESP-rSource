*Geometry 1.1,GEN,man_plt                       #  tag file-version, file-format, zone-name
*date Wed Sep 18 17:44:51 2024
man_plt uses a plant component to represent MVHR
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   9.00000   0.00000   0.00000
*vertex  12.00000   0.00000   0.00000
*vertex  12.00000   4.50000   0.00000
*vertex  10.00000   4.50000   0.00000
*vertex   9.00000   4.50000   0.00000           #   5
*vertex   9.00000   0.00000   3.00000
*vertex  12.00000   0.00000   3.00000
*vertex  12.00000   4.50000   3.00000
*vertex  10.00000   4.50000   3.00000
*vertex   9.00000   4.50000   3.00000           #  10
*vertex   9.00000   0.00000   0.90000
*vertex  12.00000   0.00000   0.90000
*vertex  10.00000   0.00000   0.90000
*vertex  11.00000   0.00000   0.90000
*vertex   9.10000   0.00000   1.00000           #  15
*vertex  11.90000   0.00000   1.00000
*vertex  11.90000   0.00000   2.90000
*vertex   9.10000   0.00000   2.90000
*vertex  11.90000   4.50000   0.10000
*vertex  10.10000   4.50000   0.10000           #  20
*vertex  10.10000   4.50000   2.90000
*vertex  11.90000   4.50000   2.90000
# 
# tag, number of vertices followed by list of associated vert
*edges,5,2,3,8,7,12
*edges,10,3,4,9,8,3,19,22,21,20,19
*edges,4,4,5,10,9
*edges,5,5,1,11,6,10
*edges,5,6,7,8,9,10                             #   5
*edges,5,1,5,4,3,2
*edges,6,1,2,12,14,13,11
*edges,12,11,13,14,12,7,6,11,15,18,17,16,15
*edges,4,15,16,17,18
*edges,4,19,20,21,22                            #  10
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf pt_general   ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,SIMILAR      000    000  #   1 identical environment
*surf part_frame   ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf door         ,VERT    ,-            ,-        ,-        ,door                     ,OPAQUE           ,SIMILAR      000    000  #   3 identical environment
*surf pt_other     ,VERT    ,-            ,-        ,-        ,gyp_gyp_ptn              ,OPAQUE           ,ANOTHER      003    001  #   4 to pt_general:man_explic
*surf ceiling      ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,SIMILAR      000    000  #   5 identical environment
*surf floor        ,FLOR    ,-            ,-        ,-        ,susp_flr_re              ,OPAQUE           ,SIMILAR      000    000  #   6 identical environment
*surf spandral     ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf frame        ,VERT    ,-            ,-        ,-        ,insul_frame              ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf glazing      ,VERT    ,frame        ,-        ,-        ,dbl_glz                  ,DCF7671_06nb     ,EXTERIOR     000    000  #   9 external
*surf part_glaz    ,VERT    ,part_frame   ,-        ,-        ,dbl_glz                  ,DCF7671_06nb     ,SIMILAR      000    000  #  10 identical environment
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    13.50 0                      # zone base list
