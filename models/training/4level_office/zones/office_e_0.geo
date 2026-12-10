*Geometry 1.1,GEN,office_e_0                    #  tag file-version, file-format, zone-name
*date Tue Sep 17 18:19:17 2024
office_e_0 describes a...occupied space on ground floor
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000   8.00000   0.35000
*vertex  40.00000   8.00000   0.35000
*vertex  40.00000  26.00000   0.35000
*vertex  26.00000  26.00000   0.35000
*vertex  29.00000  14.00000   0.35000           #   5
*vertex  25.00000  14.00000   0.35000
*vertex  25.00000   8.00000   3.15000
*vertex  40.00000   8.00000   3.15000
*vertex  40.00000  26.00000   3.15000
*vertex  26.00000  26.00000   3.15000           #  10
*vertex  29.00000  14.00000   3.15000
*vertex  25.00000  14.00000   3.15000
*vertex  39.90000  26.00000   1.15000
*vertex  39.90000  26.00000   2.55000
*vertex  40.00000  12.00000   1.15000           #  15
*vertex  40.00000  15.00000   1.15000
*vertex  40.00000  15.00000   2.55000
*vertex  40.00000  12.00000   2.55000
*vertex  40.00000  20.00000   1.15000
*vertex  40.00000  20.00000   2.55000           #  20
*vertex  27.00000  26.00000   1.15000
*vertex  27.00000  26.00000   2.55000
*vertex  40.00000  17.30000   1.15000
*vertex  40.00000  17.30000   2.55000
*vertex  40.00000  16.00000   0.35000           #  25
*vertex  40.00000  16.00000   3.15000
*vertex  25.30000   8.00000   1.35000
*vertex  39.70000   8.00000   1.35000
*vertex  39.70000   8.00000   2.50000
*vertex  25.30000   8.00000   2.50000           #  30
*vertex  26.00000  20.00000   0.35000
*vertex  26.00000  20.00000   3.15000
*vertex  29.00000  20.00000   3.15000
*vertex  29.00000  20.00000   0.35000
*vertex  25.38000   8.00000   1.43000           #  35
*vertex  39.62000   8.00000   1.43000
*vertex  39.62000   8.00000   2.42000
*vertex  25.38000   8.00000   2.42000
*vertex  39.82000  26.00000   1.23000
*vertex  27.08000  26.00000   1.23000           #  40
*vertex  27.08000  26.00000   2.47000
*vertex  39.82000  26.00000   2.47000
*vertex  40.00000  12.08000   1.23000
*vertex  40.00000  14.92000   1.23000
*vertex  40.00000  14.92000   2.47000           #  45
*vertex  40.00000  12.08000   2.47000
*vertex  40.00000  17.38000   1.23000
*vertex  40.00000  19.92000   1.23000
*vertex  40.00000  19.92000   2.47000
*vertex  40.00000  17.38000   2.47000           #  50
# 
# tag, number of vertices followed by list of associated vert
*edges,10,2,25,26,8,2,15,18,17,16,15
*edges,10,3,4,10,9,3,13,14,22,21,13
*edges,4,4,31,32,10
*edges,4,5,6,12,11
*edges,4,6,1,7,12                               #   5
*edges,9,7,8,26,9,10,32,33,11,12
*edges,9,1,6,5,34,31,4,3,25,2
*edges,10,13,21,22,14,13,39,42,41,40,39
*edges,10,15,16,17,18,15,43,46,45,44,43
*edges,10,23,19,20,24,23,47,50,49,48,47         #  10
*edges,10,25,3,9,26,25,23,24,20,19,23
*edges,10,1,2,8,7,1,27,30,29,28,27
*edges,10,27,28,29,30,27,35,38,37,36,35
*edges,4,31,34,33,32
*edges,4,34,5,11,33                             #  15
*edges,4,35,36,37,38
*edges,4,39,40,41,42
*edges,4,43,44,45,46
*edges,4,47,48,49,50
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf east         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf north_1      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf west_1       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    001  #   3 to ptn_a:entry_core
*surf north_2      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    004  #   4 to north_2:entry_core
*surf west_2       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      002    005  #   5 to west_2:office_w_0
*surf top          ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      016    015  #   6 to ovr_off_g_e:ceiling_g
*surf bottom       ,FLOR    ,-            ,-        ,-        ,foundation               ,OPAQUE           ,GROUND       000    001  #   7 user def grnd profile  1
*surf frm_north    ,VERT    ,north_1      ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf frm_est_1    ,VERT    ,east         ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   9 external
*surf frm_est_2    ,VERT    ,east_b       ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #  10 external
*surf east_b       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  11 external
*surf south_wall   ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  12 external
*surf south_frame  ,VERT    ,south_wall   ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #  13 external
*surf ptn_core_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    002  #  14 to ptn_b:entry_core
*surf ptn_cor_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      007    003  #  15 to ptn_c:entry_core
*surf south_gl     ,VERT    ,south_frame  ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  16 external
*surf north_gl     ,VERT    ,frm_north    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  17 external
*surf est_1_gl     ,VERT    ,frm_est_1    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  18 external
*surf est_2_gl     ,VERT    ,frm_est_2    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  19 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc all_applicable   4                  # insolation sources
8 9 10 13
# 
*base_list 1 7,   240.00 0                      # zone base list
