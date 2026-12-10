*Geometry 1.1,GEN,office_w2w                    #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:17 2024
office_w2w is the west facing perimeter of 2nd level
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  10.00000   8.00000   8.05000
*vertex  10.00000  26.00000   8.05000
*vertex  10.00000   8.00000  10.85000
*vertex  10.00000  26.00000  10.85000
*vertex  10.00000  12.00000   8.85000           #   5
*vertex  10.00000  15.00000   8.85000
*vertex  10.00000  15.00000  10.25000
*vertex  10.00000  12.00000  10.25000
*vertex  10.00000  20.00000   8.85000
*vertex  10.00000  20.00000  10.25000           #  10
*vertex  10.00000  17.30000   8.85000
*vertex  10.00000  17.30000  10.25000
*vertex  10.00000  16.00000   8.05000
*vertex  10.00000  16.00000  10.85000
*vertex  15.00000  13.00000   8.05000           #  15
*vertex  15.00000  13.00000  10.85000
*vertex  15.00000  21.00000   8.05000
*vertex  15.00000  21.00000  10.85000
*vertex  10.10000  16.00000   8.15000
*vertex  14.90000  16.00000   8.15000           #  20
*vertex  14.90000  16.00000  10.75000
*vertex  10.10000  16.00000  10.75000
*vertex  10.00000  14.92000   8.93000
*vertex  10.00000  12.08000   8.93000
*vertex  10.00000  12.08000  10.17000           #  25
*vertex  10.00000  14.92000  10.17000
*vertex  10.00000  19.92000   8.93000
*vertex  10.00000  17.38000   8.93000
*vertex  10.00000  17.38000  10.17000
*vertex  10.00000  19.92000  10.17000           #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,10,13,1,3,14,13,6,7,8,5,6
*edges,5,3,16,18,4,14
*edges,5,1,13,2,17,15
*edges,10,6,5,8,7,6,23,26,25,24,23
*edges,10,9,11,12,10,9,27,30,29,28,27           #   5
*edges,10,2,13,14,4,2,9,10,12,11,9
*edges,4,1,15,16,3
*edges,4,17,2,4,18
*edges,4,15,17,18,16
*edges,4,20,19,22,21                            #  10
*edges,4,19,20,21,22
*edges,4,23,24,25,26
*edges,4,27,28,29,30
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf wast         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf top          ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      018    015  #   2 to over_w2w:ceiling_2
*surf bottom       ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      017    015  #   3 to under_off_w:ceiling_1
*surf frm_wst_1    ,VERT    ,wast         ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf frm_wst_2    ,VERT    ,wast_b       ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf wast_b       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf sw_ptn       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    006  #   7 to sw_ptn:office_2_sth
*surf nw_ptn       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    005  #   8 to nw_ptn:office_2_nor
*surf corid_b      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    014  #   9 to west_p_cor:passage_2
*surf wf_ptn_e     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      014    011  #  10 to wf_ptn_ee:office_w2w
*surf wf_ptn_ee    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      014    010  #  11 to wf_ptn_e:office_w2w
*surf gl_wst_1     ,VERT    ,frm_wst_1    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  12 external
*surf gl_wst_2     ,VERT    ,frm_wst_2    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  13 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable   6                   # list of surfs
1 4 5 6 12 13
# 
*insol_calc all_applicable   2                  # insolation sources
4 5
# 
*base_list 0 65.00 1                            # zone base
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,9.2450,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1a window_frame  # block   1
*obs,9.3450,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1b window_frame  # block   2
*obs,9.4450,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1c window_frame  # block   3
*obs,9.5450,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1d window_frame  # block   4
*obs,9.6450,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1e window_frame  # block   5
*obs,9.7450,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1f window_frame  # block   6
*obs,9.8450,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1g window_frame  # block   7
*obs,9.9450,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1g window_frame  # block   8
*end_block
