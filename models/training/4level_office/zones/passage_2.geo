*Geometry 1.1,GEN,passage_2                     #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:22 2024
passage_2 is the passages of level 2 wraps around core
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  34.00000  14.00000   8.05000
*vertex  25.00000  14.00000   8.05000
*vertex  34.00000  14.00000  10.85000
*vertex  25.00000  14.00000  10.85000
*vertex  25.00000  20.00000   8.05000           #   5
*vertex  25.00000  20.00000  10.85000
*vertex  34.00000  20.00000  10.85000
*vertex  34.00000  20.00000   8.05000
*vertex  25.00000  13.00000   8.05000
*vertex  25.00000  13.00000  10.85000           #  10
*vertex  35.00000  13.00000   8.05000
*vertex  35.00000  13.00000  10.85000
*vertex  35.00000  21.00000   8.05000
*vertex  35.00000  21.00000  10.85000
*vertex  25.00000  21.00000  10.85000           #  15
*vertex  25.00000  21.00000   8.05000
*vertex  15.00000  13.00000   8.05000
*vertex  15.00000  13.00000  10.85000
*vertex  16.00000  14.00000   8.05000
*vertex  16.00000  14.00000  10.85000           #  20
*vertex  16.00000  20.00000   8.05000
*vertex  16.00000  20.00000  10.85000
*vertex  15.00000  21.00000   8.05000
*vertex  15.00000  21.00000  10.85000
*vertex  27.00000  13.00000   8.05000           #  25
*vertex  23.00000  13.00000   8.05000
*vertex  27.00000  13.00000  10.85000
*vertex  23.00000  13.00000  10.85000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,4,3
*edges,9,14,15,6,7,3,4,10,27,12
*edges,9,13,11,25,9,2,1,8,5,16
*edges,4,5,8,7,6
*edges,4,8,1,3,7                                #   5
*edges,6,9,25,11,12,27,10
*edges,4,13,16,15,14
*edges,4,11,13,14,12
*edges,6,17,26,9,10,28,18
*edges,4,2,19,20,4                              #  10
*edges,4,19,21,22,20
*edges,4,16,23,24,15
*edges,4,21,5,6,22
*edges,4,23,17,18,24
*edges,9,18,28,10,4,20,22,6,15,24               #  15
*edges,9,9,26,17,23,16,5,21,19,2
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf north_2      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    003  #   1 to north_2:core_two
*surf top          ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      018    020  #   2 to top_epag:ceiling_2
*surf bottom       ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      017    021  #   3 to bottom_ep2:ceiling_1
*surf ptn_core_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    001  #   4 to ptn_core_a:core_two
*surf ptn_cor_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    002  #   5 to ptn_cor_b:core_two
*surf corid_a      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    017  #   6 to corid_ae:office_2_sth
*surf corid_c      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    013  #   7 to corid_ce:office_2_nor
*surf corid_b      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      013    009  #   8 to corid_b:office_e2e
*surf corid_aw     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    005  #   9 to corid_a:office_2_sth
*surf north_2w     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    006  #  10 to ptn_f:core_two
*surf ptn_cor_bw   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    005  #  11 to ptn_e:core_two
*surf corid_cw     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    006  #  12 to corid_c:office_2_nor
*surf ptn_core_aw  ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    004  #  13 to ptn_d:core_two
*surf west_p_cor   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      014    009  #  14 to corid_b:office_w2w
*surf top_w        ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      018    021  #  15 to top_wpag:ceiling_2
*surf bottom_w     ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      017    020  #  16 to bottom_wp2:ceiling_1
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 2 3 16,    52.00 2                   # zone base list
