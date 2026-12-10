*Geometry 1.1,GEN,ceiling_g                     #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:28 2024
ceiling_g ceiling over the ground level
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000   8.00000   3.15000
*vertex  40.00000   8.00000   3.15000
*vertex  40.00000  26.00000   3.15000
*vertex  25.00000  26.00000   3.15000
*vertex  29.00000  14.00000   3.15000           #   5
*vertex  25.00000  14.00000   3.15000
*vertex  25.00000   8.00000   4.20000
*vertex  40.00000   8.00000   4.20000
*vertex  40.00000  26.00000   4.20000
*vertex  25.00000  26.00000   4.20000           #  10
*vertex  29.00000  14.00000   4.20000
*vertex  25.00000  14.00000   4.20000
*vertex  10.00000   8.00000   3.15000
*vertex  10.00000   8.00000   4.20000
*vertex  10.00000  26.00000   3.15000           #  15
*vertex  10.00000  26.00000   4.20000
*vertex  21.00000  20.00000   3.15000
*vertex  21.00000  20.00000   4.20000
*vertex  21.00000  14.00000   3.15000
*vertex  21.00000  14.00000   4.20000           #  20
*vertex  25.00000  20.00000   3.15000
*vertex  29.00000  20.00000   3.15000
*vertex  25.00000  20.00000   4.20000
*vertex  29.00000  20.00000   4.20000
*vertex  40.00000  16.00000   3.15000           #  25
*vertex  26.00000  26.00000   3.15000
*vertex  26.00000  20.00000   3.15000
*vertex  24.00000  20.00000   3.15000
*vertex  24.00000  26.00000   3.15000
*vertex  10.00000  16.00000   3.15000           #  30
*vertex  27.00000   8.00000   4.20000
*vertex  23.00000   8.00000   4.20000
# 
# tag, number of vertices followed by list of associated vert
*edges,5,1,2,8,31,7
*edges,5,2,25,3,9,8
*edges,5,3,26,4,10,9
*edges,4,5,6,12,11
*edges,9,7,31,8,9,10,23,24,11,12                #   5
*edges,5,13,1,7,32,14
*edges,5,15,30,13,14,16
*edges,5,4,29,15,16,10
*edges,4,19,17,18,20
*edges,4,6,19,20,12                             #  10
*edges,9,7,12,20,18,23,10,16,14,32
*edges,5,21,27,22,24,23
*edges,4,22,5,11,24
*edges,5,17,28,21,23,18
*edges,9,2,1,6,5,22,27,26,3,25                  #  15
*edges,9,1,13,30,15,29,28,17,19,6
*edges,6,27,21,28,29,4,26
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf south_e      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf east         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf north_e      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf north_c1_f   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    011  #   4 to north_c2:entry_core
*surf top_e        ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      003    007  #   5 to bottom:office_e_1
*surf south_w      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf west         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf north_w      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf east_c1      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    010  #   9 to east_c1:entry_core
*surf north_c1     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    009  #  10 to north_c1:entry_core
*surf top_w        ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      004    007  #  11 to bottom:office_w_1
*surf core_c1_a    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    005  #  12 to core_c1_a:entry_core
*surf core_c1_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    006  #  13 to core_c1_b:entry_core
*surf core_c1w_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    007  #  14 to core_c1w_a:entry_core
*surf ovr_off_g_e  ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      001    006  #  15 to top:office_e_0
*surf ovr_off_w_g  ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      002    006  #  16 to top:office_w_0
*surf over_entr    ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      007    008  #  17 to over_entr:entry_core
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 0 312.00 1                           # zone base
