*Geometry 1.1,GEN,office_2_nor                  #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:00 2024
office_2_nor is on the north side of 2nd level passage
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  10.00000  26.00000   8.05000
*vertex  25.00000  26.00000   8.05000
*vertex  10.00000  26.00000  10.85000
*vertex  25.00000  26.00000  10.85000
*vertex  10.10000  26.00000   8.85000           #   5
*vertex  10.10000  26.00000  10.25000
*vertex  23.00000  26.00000   8.85000
*vertex  23.00000  26.00000  10.25000
*vertex  15.00000  21.00000   8.05000
*vertex  15.00000  21.00000  10.85000           #  10
*vertex  25.00000  21.00000  10.85000
*vertex  25.00000  21.00000   8.05000
*vertex  16.00000  21.10000   8.15000
*vertex  16.00000  25.90000   8.15000
*vertex  16.00000  25.90000  10.75000           #  15
*vertex  16.00000  21.10000  10.75000
*vertex  20.50000  21.10000   8.15000
*vertex  20.50000  25.90000   8.15000
*vertex  20.50000  25.90000  10.75000
*vertex  20.50000  21.10000  10.75000           #  20
*vertex  39.90000  26.00000   8.85000
*vertex  27.00000  26.00000   8.85000
*vertex  27.00000  26.00000  10.25000
*vertex  39.90000  26.00000  10.25000
*vertex  40.00000  26.00000   8.05000           #  25
*vertex  40.00000  26.00000  10.85000
*vertex  35.00000  21.00000   8.05000
*vertex  35.00000  21.00000  10.85000
*vertex  34.00000  21.10000   8.15000
*vertex  34.00000  25.90000   8.15000           #  30
*vertex  34.00000  25.90000  10.75000
*vertex  34.00000  21.10000  10.75000
*vertex  29.50000  21.10000   8.15000
*vertex  29.50000  25.90000   8.15000
*vertex  29.50000  25.90000  10.75000           #  35
*vertex  29.50000  21.10000  10.75000
*vertex  22.92000  26.00000   8.93000
*vertex  10.18000  26.00000   8.93000
*vertex  10.18000  26.00000  10.17000
*vertex  22.92000  26.00000  10.17000           #  40
*vertex  39.82000  26.00000   8.93000
*vertex  27.08000  26.00000   8.93000
*vertex  27.08000  26.00000  10.17000
*vertex  39.82000  26.00000  10.17000
# 
# tag, number of vertices followed by list of associated vert
*edges,10,2,1,3,4,2,7,8,6,5,7
*edges,6,10,11,28,26,4,3
*edges,6,1,2,25,27,12,9
*edges,10,7,5,6,8,7,37,40,39,38,37
*edges,4,1,9,10,3                               #   5
*edges,4,9,12,11,10
*edges,4,14,13,16,15
*edges,4,13,14,15,16
*edges,4,18,17,20,19
*edges,4,17,18,19,20                            #  10
*edges,10,21,22,23,24,21,41,44,43,42,41
*edges,10,25,2,4,26,25,21,24,23,22,21
*edges,4,12,27,28,11
*edges,4,29,30,31,32
*edges,4,30,29,32,31                            #  15
*edges,4,33,34,35,36
*edges,4,34,33,36,35
*edges,4,27,25,26,28
*edges,4,37,38,39,40
*edges,4,41,42,43,44                            #  20
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf north_1      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf top          ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      018    019  #   2 to over_north:ceiling_2
*surf bottom       ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      017    019  #   3 to under_north:ceiling_1
*surf frm_north    ,VERT    ,north_1      ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf nw_ptn       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      014    008  #   5 to nw_ptn:office_w2w
*surf corid_c      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    012  #   6 to corid_cw:passage_2
*surf wf_ptn_c     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    008  #   7 to wf_ptn_cc:office_2_nor
*surf wf_ptn_cc    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    007  #   8 to wf_ptn_c:office_2_nor
*surf wf_ptn_d     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    010  #   9 to wf_ptn_dd:office_2_nor
*surf wf_ptn_dd    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    009  #  10 to wf_ptn_d:office_2_nor
*surf frm_neh      ,VERT    ,north_1e     ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #  11 external
*surf north_1e     ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #  12 external
*surf corid_ce     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    007  #  13 to corid_c:passage_2
*surf ff_ptn_c     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    015  #  14 to ff_ptn_cc:office_2_nor
*surf ff_ptn_cc    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    014  #  15 to ff_ptn_c:office_2_nor
*surf ff_ptn_d     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    017  #  16 to ff_ptn_dd:office_2_nor
*surf ff_ptn_dd    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    016  #  17 to ff_ptn_d:office_2_nor
*surf ne_ptn       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      013    008  #  18 to ne_ptn:office_e2e
*surf gl_north     ,VERT    ,frm_north    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  19 external
*surf gl_neh       ,VERT    ,frm_neh      ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  20 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 3,   125.00 0                      # zone base list
