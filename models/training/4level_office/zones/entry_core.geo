*Geometry 1.1,GEN,entry_core                    #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:31:38 2024
entry_core is the entrance and core at ground level
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  26.00000  26.00000   0.35000
*vertex  26.00000  20.00000   0.35000
*vertex  26.00000  20.00000   3.15000
*vertex  26.00000  26.00000   3.15000
*vertex  29.00000  20.00000   0.35000           #   5
*vertex  29.00000  20.00000   3.15000
*vertex  29.00000  14.00000   0.35000
*vertex  29.00000  14.00000   3.15000
*vertex  25.00000  14.00000   0.35000
*vertex  25.00000  14.00000   3.15000           #  10
*vertex  25.00000  20.00000   3.15000
*vertex  29.00000  20.00000   4.20000
*vertex  25.00000  20.00000   4.20000
*vertex  29.00000  14.00000   4.20000
*vertex  21.00000  20.00000   3.15000           #  15
*vertex  24.00000  20.00000   3.15000
*vertex  21.00000  20.00000   4.20000
*vertex  24.00000  26.00000   3.15000
*vertex  21.00000  14.00000   3.15000
*vertex  21.00000  14.00000   4.20000           #  20
*vertex  25.00000  14.00000   4.20000
*vertex  24.00000  20.00000   0.35000
*vertex  24.00000  26.00000   0.35000
*vertex  21.00000  20.00000   0.35000
*vertex  21.00000  14.00000   0.35000           #  25
*vertex  25.89443  26.00000   0.49780
*vertex  24.10557  26.00000   0.49780
*vertex  24.10557  26.00000   3.00220
*vertex  25.89443  26.00000   3.00220
*vertex  21.20000  14.20000   3.15000           #  30
*vertex  28.80000  14.20000   3.15000
*vertex  28.80000  19.80000   3.15000
*vertex  21.20000  19.80000   3.15000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,4,3
*edges,4,5,2,3,6
*edges,4,7,5,6,8
*edges,4,9,7,8,10
*edges,5,3,11,13,12,6                           #   5
*edges,4,8,6,12,14
*edges,5,16,15,17,13,11
*edges,5,11,3,4,18,16
*edges,4,19,10,21,20
*edges,4,15,19,20,17                            #  10
*edges,4,10,8,14,21
*edges,4,23,22,16,18
*edges,4,22,24,15,16
*edges,4,24,25,19,15
*edges,4,25,9,10,19                             #  15
*edges,9,7,9,25,24,22,23,1,2,5
*edges,6,20,21,14,12,13,17
*edges,10,1,23,18,4,1,26,29,28,27,26
*edges,4,26,27,28,29
*edges,4,30,31,32,33                            #  20
*edges,4,31,30,33,32
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf ptn_a        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      001    003  #   1 to west_1:office_e_0
*surf ptn_b        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      001    014  #   2 to ptn_core_a:office_e_0
*surf ptn_c        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      001    015  #   3 to ptn_cor_b:office_e_0
*surf north_2      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      001    004  #   4 to north_2:office_e_0
*surf core_c1_a    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      016    012  #   5 to core_c1_a:ceiling_g
*surf core_c1_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      016    013  #   6 to core_c1_b:ceiling_g
*surf core_c1w_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      016    014  #   7 to core_c1w_a:ceiling_g
*surf over_entr    ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      016    017  #   8 to over_entr:ceiling_g
*surf north_c1     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      016    010  #   9 to north_c1:ceiling_g
*surf east_c1      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      016    009  #  10 to east_c1:ceiling_g
*surf north_c2     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      016    004  #  11 to north_c1_f:ceiling_g
*surf west_1       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      002    003  #  12 to west_1:office_w_0
*surf ptn_e        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      002    014  #  13 to ptn_core_a:office_w_0
*surf ptn_f        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      002    015  #  14 to ptn_cor_b:office_w_0
*surf ptn_g        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      002    004  #  15 to north_2:office_w_0
*surf slab_floor   ,FLOR    ,-            ,-        ,-        ,foundation               ,OPAQUE           ,GROUND       000    001  #  16 user def grnd profile  1
*surf upper_at_slb ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      008    013  #  17 to base:core_one
*surf entry_frame  ,VERT    ,-            ,-        ,-        ,window_frame             ,OPAQUE           ,EXTERIOR     000    000  #  18 external
*surf entry_door   ,VERT    ,entry_frame  ,-        ,-        ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  19 external
*surf drop_ceil    ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      007    021  #  20 to drop_ceilr:entry_core
*surf drop_ceilr   ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      007    020  #  21 to drop_ceil:entry_core
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 16,    52.00 2                     # zone base list
