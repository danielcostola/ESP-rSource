*Geometry 1.1,GEN,office_e_3                    #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:31:26 2024
office_e_3 is the office on the 3rd level east side
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000   8.00000  11.90000
*vertex  40.00000   8.00000  11.90000
*vertex  40.00000  26.00000  11.90000
*vertex  25.00000  26.00000  11.90000
*vertex  29.00000  14.00000  11.90000           #   5
*vertex  25.00000  14.00000  11.90000
*vertex  25.00000   8.00000  14.70000
*vertex  40.00000   8.00000  14.70000
*vertex  40.00000  26.00000  14.70000
*vertex  25.00000  26.00000  14.70000           #  10
*vertex  29.00000  14.00000  14.70000
*vertex  25.00000  14.00000  14.70000
*vertex  39.90000  26.00000  12.70000
*vertex  39.90000  26.00000  14.10000
*vertex  40.00000  12.00000  12.70000           #  15
*vertex  40.00000  15.00000  12.70000
*vertex  40.00000  15.00000  14.10000
*vertex  40.00000  12.00000  14.10000
*vertex  40.00000  20.00000  12.70000
*vertex  40.00000  20.00000  14.10000           #  20
*vertex  27.00000  26.00000  12.70000
*vertex  27.00000  26.00000  14.10000
*vertex  40.00000  17.30000  12.70000
*vertex  40.00000  17.30000  14.10000
*vertex  40.00000  16.00000  11.90000           #  25
*vertex  40.00000  16.00000  14.70000
*vertex  25.30000   8.00000  12.90000
*vertex  39.70000   8.00000  12.90000
*vertex  39.70000   8.00000  14.05000
*vertex  25.30000   8.00000  14.05000           #  30
*vertex  25.00000  20.00000  11.90000
*vertex  25.00000  20.00000  14.70000
*vertex  29.00000  20.00000  14.70000
*vertex  29.00000  20.00000  11.90000
*vertex  34.00000  14.00000  11.90000           #  35
*vertex  34.00000  20.00000  11.90000
*vertex  39.82000  26.00000  12.78000
*vertex  27.08000  26.00000  12.78000
*vertex  27.08000  26.00000  14.02000
*vertex  39.82000  26.00000  14.02000           #  40
*vertex  40.00000  12.08000  12.78000
*vertex  40.00000  14.92000  12.78000
*vertex  40.00000  14.92000  14.02000
*vertex  40.00000  12.08000  14.02000
*vertex  40.00000  17.38000  12.78000           #  45
*vertex  40.00000  19.92000  12.78000
*vertex  40.00000  19.92000  14.02000
*vertex  40.00000  17.38000  14.02000
*vertex  25.38000   8.00000  12.98000
*vertex  39.62000   8.00000  12.98000           #  50
*vertex  39.62000   8.00000  13.97000
*vertex  25.38000   8.00000  13.97000
# 
# tag, number of vertices followed by list of associated vert
*edges,10,2,25,26,8,2,15,18,17,16,15
*edges,10,3,4,10,9,3,13,14,22,21,13
*edges,4,4,31,32,10
*edges,4,5,6,12,11
*edges,4,6,1,7,12                               #   5
*edges,9,7,8,26,9,10,32,33,11,12
*edges,11,1,6,5,35,36,34,31,4,3,25,2
*edges,10,13,21,22,14,13,37,40,39,38,37
*edges,10,15,16,17,18,15,41,44,43,42,41
*edges,10,23,19,20,24,23,45,48,47,46,45         #  10
*edges,10,25,3,9,26,25,23,24,20,19,23
*edges,10,1,2,8,7,1,27,30,29,28,27
*edges,10,27,28,29,30,27,49,52,51,50,49
*edges,4,31,34,33,32
*edges,4,34,5,11,33                             #  15
*edges,4,35,5,34,36
*edges,4,37,38,39,40
*edges,4,41,42,43,44
*edges,4,45,46,47,48
*edges,4,49,50,51,52                            #  20
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf east         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf north_1      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf west_1       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      006    003  #   3 to west_1:office_w_3
*surf north_2      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      010    003  #   4 to ptn_f:core_top
*surf west_2       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      006    005  #   5 to west_2:office_w_3
*surf top          ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      019    007  #   6 to top:roof
*surf bottom       ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      018    004  #   7 to top_e:ceiling_2
*surf frm_north    ,VERT    ,north_1      ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf frm_est_1    ,VERT    ,east         ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   9 external
*surf frm_est_2    ,VERT    ,east_b       ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #  10 external
*surf east_b       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  11 external
*surf south_wall   ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  12 external
*surf south_frm    ,VERT    ,south_wall   ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #  13 external
*surf ptn_core_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      010    001  #  14 to ptn_core_a:core_top
*surf ptn_cor_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      010    002  #  15 to ptn_cor_b:core_top
*surf top_e        ,FLOR    ,bottom       ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      009    018  #  16 to top_e:core_two
*surf gl_north     ,VERT    ,frm_north    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  17 external
*surf gl_est_1     ,VERT    ,frm_est_1    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  18 external
*surf gl_est_2     ,VERT    ,frm_est_2    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  19 external
*surf south_gl     ,VERT    ,south_frm    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  20 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable  12                   # list of surfs
1 2 8 9 10 11 12 13 17 18 19 20
# 
*insol_calc all_applicable   4                  # insolation sources
8 9 10 13
# 
*base_list 2 7 16,   246.00 0                   # zone base list
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,25.2900,7.2450,14.1000,14.4200,0.0200,0.2000,0.00,1.00,fin_ra window_frame  # block   1
*obs,25.2900,7.3450,14.1000,14.4200,0.0200,0.2000,0.00,1.00,fin_ra window_frame  # block   2
*obs,25.2900,7.4450,14.1000,14.4200,0.0200,0.2000,0.00,1.00,fin_rb window_frame  # block   3
*obs,25.2900,7.5450,14.1000,14.4200,0.0200,0.2000,0.00,1.00,fin_rc window_frame  # block   4
*obs,25.2900,7.6450,14.1000,14.4200,0.0200,0.2000,0.00,1.00,fin_rd window_frame  # block   5
*obs,25.2900,7.7450,14.1000,14.4200,0.0200,0.2000,0.00,1.00,fin_re window_frame  # block   6
*obs,25.2900,7.8450,14.1000,14.4200,0.0200,0.2000,0.00,1.00,fin_rf window_frame  # block   7
*obs,25.2900,7.9450,14.1000,14.4200,0.0200,0.2000,0.00,1.00,fin_rg window_frame  # block   8
*obs,40.0550,8.1000,14.1000,17.8000,0.0200,0.2000,90.00,1.00,wine1a window_frame  # block   9
*obs,40.1550,8.1000,14.1000,17.8000,0.0200,0.2000,90.00,1.00,wine1b window_frame  # block  10
*obs,40.2550,8.1000,14.1000,17.8000,0.0200,0.2000,90.00,1.00,wine1c window_frame  # block  11
*obs,40.3550,8.1000,14.1000,17.8000,0.0200,0.2000,90.00,1.00,wine1d window_frame  # block  12
*obs,40.4550,8.1000,14.1000,17.8000,0.0200,0.2000,90.00,1.00,wine1e window_frame  # block  13
*obs,40.5550,8.1000,14.1000,17.8000,0.0200,0.2000,90.00,1.00,wine1f window_frame  # block  14
*obs,40.6550,8.1000,14.1000,17.8000,0.0200,0.2000,90.00,1.00,wine1g window_frame  # block  15
*obs,40.7550,8.1000,14.1000,17.8000,0.0200,0.2000,90.00,1.00,wine1g window_frame  # block  16
*end_block
