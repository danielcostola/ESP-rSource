*Geometry 1.1,GEN,office_2_sth                  #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:05 2024
office_2_sth is the south perimeter cellular offices
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000   8.00000   8.05000
*vertex  10.00000   8.00000   8.05000
*vertex  25.00000   8.00000  10.85000
*vertex  10.00000   8.00000  10.85000
*vertex  24.70000   8.00000   9.05000           #   5
*vertex  10.30000   8.00000   9.05000
*vertex  10.30000   8.00000  10.20000
*vertex  24.70000   8.00000  10.20000
*vertex  25.00000  13.00000   8.05000
*vertex  25.00000  13.00000  10.85000           #  10
*vertex  15.00000  13.00000   8.05000
*vertex  15.00000  13.00000  10.85000
*vertex  16.00000   8.10000   8.15000
*vertex  16.00000  12.90000   8.15000
*vertex  16.00000  12.90000  10.75000           #  15
*vertex  16.00000   8.10000  10.75000
*vertex  20.50000   8.10000   8.15000
*vertex  20.50000  12.90000   8.15000
*vertex  20.50000  12.90000  10.75000
*vertex  20.50000   8.10000  10.75000           #  20
*vertex  40.00000   8.00000   8.05000
*vertex  40.00000   8.00000  10.85000
*vertex  25.30000   8.00000   9.05000
*vertex  25.30000   8.00000  10.20000
*vertex  39.70000   8.00000  10.20000           #  25
*vertex  39.70000   8.00000   9.05000
*vertex  34.00000   8.10000   8.15000
*vertex  34.00000  12.90000   8.15000
*vertex  34.00000  12.90000  10.75000
*vertex  34.00000   8.10000  10.75000           #  30
*vertex  29.50000   8.10000   8.15000
*vertex  29.50000  12.90000   8.15000
*vertex  29.50000  12.90000  10.75000
*vertex  29.50000   8.10000  10.75000
*vertex  35.00000  13.00000   8.05000           #  35
*vertex  35.00000  13.00000  10.85000
*vertex  10.38000   8.00000   9.13000
*vertex  24.62000   8.00000   9.13000
*vertex  24.62000   8.00000  10.12000
*vertex  10.38000   8.00000  10.12000           #  40
*vertex  25.38000   8.00000   9.13000
*vertex  39.62000   8.00000   9.13000
*vertex  39.62000   8.00000  10.12000
*vertex  25.38000   8.00000  10.12000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,4,3,10,12
*edges,4,9,1,2,11
*edges,10,2,1,3,4,2,6,7,8,5,6
*edges,10,6,5,8,7,6,37,40,39,38,37
*edges,4,9,11,12,10                             #   5
*edges,4,11,2,4,12
*edges,4,14,13,16,15
*edges,4,13,14,15,16
*edges,4,18,17,20,19
*edges,4,17,18,19,20                            #  10
*edges,10,1,21,22,3,1,23,24,25,26,23
*edges,10,23,26,25,24,23,41,44,43,42,41
*edges,4,27,28,29,30
*edges,4,28,27,30,29
*edges,4,31,32,33,34                            #  15
*edges,4,32,31,34,33
*edges,4,35,9,10,36
*edges,4,21,35,36,22
*edges,4,3,22,36,10
*edges,4,21,1,9,35                              #  20
*edges,4,37,38,39,40
*edges,4,41,42,43,44
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf top          ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      018    018  #   1 to over_sw:ceiling_2
*surf bottom       ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      017    017  #   2 to under_off_sw:ceiling_1
*surf south_wall   ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf south_swfrm  ,VERT    ,south_wall   ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf corid_a      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    009  #   5 to corid_aw:passage_2
*surf sw_ptn       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      014    007  #   6 to sw_ptn:office_w2w
*surf wf_ptn_a     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    008  #   7 to wf_ptn_aa:office_2_sth
*surf wf_ptn_aa    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    007  #   8 to wf_ptn_a:office_2_sth
*surf wf_ptn_b     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    010  #   9 to wf_ptn_bb:office_2_sth
*surf wf_ptn_bb    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    009  #  10 to wf_ptn_b:office_2_sth
*surf south_walle  ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  11 external
*surf south_sefrm  ,VERT    ,south_walle  ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #  12 external
*surf ff_ptn_a     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    014  #  13 to ff_ptn_aa:office_2_sth
*surf ff_ptn_aa    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    013  #  14 to ff_ptn_a:office_2_sth
*surf ff_ptn_b     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    016  #  15 to ff_ptn_bb:office_2_sth
*surf ff_ptn_bb    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    015  #  16 to ff_ptn_b:office_2_sth
*surf corid_ae     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    006  #  17 to corid_a:passage_2
*surf se_ptn       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      013    007  #  18 to se_ptn:office_e2e
*surf top_e        ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      018    017  #  19 to over_se:ceiling_2
*surf base_east    ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      017    018  #  20 to under_off_se:ceiling_1
*surf south_swgl   ,VERT    ,south_swfrm  ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  21 external
*surf south_segl   ,VERT    ,south_sefrm  ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  22 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable   6                   # list of surfs
3 4 11 12 21 22
# 
*insol_calc all_applicable   2                  # insolation sources
4 12
# 
*base_list 0 125.00 1                           # zone base
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,10.2900,7.2450,10.2500,29.4200,0.0200,0.2000,0.00,1.00,fin_ra window_frame  # block   1
*obs,10.2900,7.3450,10.2500,29.4200,0.0200,0.2000,0.00,1.00,fin_rb window_frame  # block   2
*obs,10.2900,7.4450,10.2500,29.4200,0.0200,0.2000,0.00,1.00,fin_rc window_frame  # block   3
*obs,10.2900,7.5450,10.2500,29.4200,0.0200,0.2000,0.00,1.00,fin_rd window_frame  # block   4
*obs,10.2900,7.6450,10.2500,29.4200,0.0200,0.2000,0.00,1.00,fin_re window_frame  # block   5
*obs,10.2900,7.7450,10.2500,29.4200,0.0200,0.2000,0.00,1.00,fin_rf window_frame  # block   6
*obs,10.2900,7.8450,10.2500,29.4200,0.0200,0.2000,0.00,1.00,fin_rg window_frame  # block   7
*obs,10.2900,7.9450,10.2500,29.4200,0.0200,0.2000,0.00,1.00,fin_rh window_frame  # block   8
*end_block
