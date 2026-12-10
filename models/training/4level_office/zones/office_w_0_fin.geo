*Geometry 1.1,GEN,office_w_0                    #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:31:10 2024
office_w_0 is the west office at ground level
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000   8.00000   0.35000
*vertex  10.00000   8.00000   0.35000
*vertex  10.00000  26.00000   0.35000
*vertex  24.00000  26.00000   0.35000
*vertex  21.00000  14.00000   0.35000           #   5
*vertex  25.00000  14.00000   0.35000
*vertex  25.00000   8.00000   3.15000
*vertex  10.00000   8.00000   3.15000
*vertex  10.00000  26.00000   3.15000
*vertex  24.00000  26.00000   3.15000           #  10
*vertex  21.00000  14.00000   3.15000
*vertex  25.00000  14.00000   3.15000
*vertex  10.10000  26.00000   1.15000
*vertex  10.10000  26.00000   2.55000
*vertex  10.00000  12.00000   1.15000           #  15
*vertex  10.00000  15.00000   1.15000
*vertex  10.00000  15.00000   2.55000
*vertex  10.00000  12.00000   2.55000
*vertex  10.00000  20.00000   1.15000
*vertex  10.00000  20.00000   2.55000           #  20
*vertex  23.00000  26.00000   1.15000
*vertex  23.00000  26.00000   2.55000
*vertex  10.00000  17.30000   1.15000
*vertex  10.00000  17.30000   2.55000
*vertex  10.00000  16.00000   0.35000           #  25
*vertex  10.00000  16.00000   3.15000
*vertex  24.70000   8.00000   1.35000
*vertex  10.30000   8.00000   1.35000
*vertex  10.30000   8.00000   2.50000
*vertex  24.70000   8.00000   2.50000           #  30
*vertex  24.00000  20.00000   0.35000
*vertex  24.00000  20.00000   3.15000
*vertex  21.00000  20.00000   3.15000
*vertex  21.00000  20.00000   0.35000
*vertex  22.92000  26.00000   1.23000           #  35
*vertex  10.18000  26.00000   1.23000
*vertex  10.18000  26.00000   2.47000
*vertex  22.92000  26.00000   2.47000
*vertex  10.00000  14.92000   1.23000
*vertex  10.00000  12.08000   1.23000           #  40
*vertex  10.00000  12.08000   2.47000
*vertex  10.00000  14.92000   2.47000
*vertex  10.00000  19.92000   1.23000
*vertex  10.00000  17.38000   1.23000
*vertex  10.00000  17.38000   2.47000           #  45
*vertex  10.00000  19.92000   2.47000
*vertex  10.38000   8.00000   1.43000
*vertex  24.62000   8.00000   1.43000
*vertex  24.62000   8.00000   2.42000
*vertex  10.38000   8.00000   2.42000           #  50
# 
# tag, number of vertices followed by list of associated vert
*edges,10,25,2,8,26,25,16,17,18,15,16
*edges,10,4,3,9,10,4,21,22,14,13,21
*edges,4,31,4,10,32
*edges,4,6,5,11,12
*edges,4,1,6,12,7                               #   5
*edges,9,8,7,12,11,33,32,10,9,26
*edges,9,6,1,2,25,3,4,31,34,5
*edges,10,21,13,14,22,21,35,38,37,36,35
*edges,10,16,15,18,17,16,39,42,41,40,39
*edges,10,19,23,24,20,19,43,46,45,44,43         #  10
*edges,10,3,25,26,9,3,19,20,24,23,19
*edges,10,2,1,7,8,2,28,29,30,27,28
*edges,10,28,27,30,29,28,47,50,49,48,47
*edges,4,34,31,32,33
*edges,4,5,34,33,11                             #  15
*edges,4,35,36,37,38
*edges,4,39,40,41,42
*edges,4,43,44,45,46
*edges,4,47,48,49,50
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf west_a       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf north_wall   ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf west_1       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    012  #   3 to west_1:entry_core
*surf north_2      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    015  #   4 to ptn_g:entry_core
*surf west_2       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      001    005  #   5 to west_2:office_e_0
*surf top          ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      016    016  #   6 to ovr_off_w_g:ceiling_g
*surf bottom       ,FLOR    ,-            ,-        ,-        ,foundation               ,OPAQUE           ,GROUND       000    001  #   7 user def grnd profile  1
*surf frm_north    ,VERT    ,north_wall   ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf frm_wst_1    ,VERT    ,west_a       ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   9 external
*surf frm_wst_2    ,VERT    ,east_b       ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #  10 external
*surf east_b       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  11 external
*surf south_wall   ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  12 external
*surf south_frm    ,VERT    ,south_wall   ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #  13 external
*surf ptn_core_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    013  #  14 to ptn_e:entry_core
*surf ptn_cor_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    014  #  15 to ptn_f:entry_core
*surf north_gl     ,VERT    ,frm_north    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  16 external
*surf gl_wst_1     ,VERT    ,frm_wst_1    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  17 external
*surf gl_wst_2     ,VERT    ,frm_wst_2    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  18 external
*surf south_gl     ,VERT    ,south_frm    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  19 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable  12                   # list of surfs
1 2 8 9 10 11 12 13 16 17 18 19
# 
*insol_calc all_applicable   4                  # insolation sources
8 9 10 13
# 
*base_list 1 7,   240.00 0                      # zone base list
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,10.2900,7.2450,2.5500,14.4200,0.0200,0.2000,0.00,1.00,fin_ra window_frame  # block   1
*obs,10.2900,7.3450,2.5500,14.4200,0.0200,0.2000,0.00,1.00,fin_ra window_frame  # block   2
*obs,10.2900,7.4450,2.5500,14.4200,0.0200,0.2000,0.00,1.00,fin_rb window_frame  # block   3
*obs,10.2900,7.5450,2.5500,14.4200,0.0200,0.2000,0.00,1.00,fin_rc window_frame  # block   4
*obs,10.2900,7.6450,2.5500,14.4200,0.0200,0.2000,0.00,1.00,fin_rd window_frame  # block   5
*obs,10.2900,7.7450,2.5500,14.4200,0.0200,0.2000,0.00,1.00,fin_re window_frame  # block   6
*obs,10.2900,7.8450,2.5500,14.4200,0.0200,0.2000,0.00,1.00,fin_rf window_frame  # block   7
*obs,10.2900,7.9450,2.5500,14.4200,0.0200,0.2000,0.00,1.00,fin_rg window_frame  # block   8
*obs,9.2450,8.1000,2.5500,17.8000,0.0200,0.2000,90.00,1.00,wine1a window_frame  # block   9
*obs,9.3450,8.1000,2.5500,17.8000,0.0200,0.2000,90.00,1.00,wine1b window_frame  # block  10
*obs,9.4450,8.1000,2.5500,17.8000,0.0200,0.2000,90.00,1.00,wine1c window_frame  # block  11
*obs,9.5450,8.1000,2.5500,17.8000,0.0200,0.2000,90.00,1.00,wine1d window_frame  # block  12
*obs,9.6450,8.1000,2.5500,17.8000,0.0200,0.2000,90.00,1.00,wine1e window_frame  # block  13
*obs,9.7450,8.1000,2.5500,17.8000,0.0200,0.2000,90.00,1.00,wine1f window_frame  # block  14
*obs,9.8450,8.1000,2.5500,17.8000,0.0200,0.2000,90.00,1.00,wine1g window_frame  # block  15
*obs,9.9450,8.1000,2.5500,17.8000,0.0200,0.2000,90.00,1.00,wine1g window_frame  # block  16
*end_block
