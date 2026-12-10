*Geometry 1.1,GEN,office_e2e                    #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:11 2024
office_e2e is the east perimeter offices of level 2
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  40.00000   8.00000   8.05000
*vertex  40.00000  26.00000   8.05000
*vertex  40.00000   8.00000  10.85000
*vertex  40.00000  26.00000  10.85000
*vertex  40.00000  12.00000   8.85000           #   5
*vertex  40.00000  15.00000   8.85000
*vertex  40.00000  15.00000  10.25000
*vertex  40.00000  12.00000  10.25000
*vertex  40.00000  20.00000   8.85000
*vertex  40.00000  20.00000  10.25000           #  10
*vertex  40.00000  17.30000   8.85000
*vertex  40.00000  17.30000  10.25000
*vertex  40.00000  16.00000   8.05000
*vertex  40.00000  16.00000  10.85000
*vertex  35.00000  13.00000   8.05000           #  15
*vertex  35.00000  13.00000  10.85000
*vertex  35.00000  21.00000   8.05000
*vertex  35.00000  21.00000  10.85000
*vertex  39.90000  16.00000   8.15000
*vertex  35.10000  16.00000   8.15000           #  20
*vertex  35.10000  16.00000  10.75000
*vertex  39.90000  16.00000  10.75000
*vertex  40.00000  12.08000   8.93000
*vertex  40.00000  14.92000   8.93000
*vertex  40.00000  14.92000  10.17000           #  25
*vertex  40.00000  12.08000  10.17000
*vertex  40.00000  17.38000   8.93000
*vertex  40.00000  19.92000   8.93000
*vertex  40.00000  19.92000  10.17000
*vertex  40.00000  17.38000  10.17000           #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,13,14,3,1,5,8,7,6,5
*edges,5,3,14,4,18,16
*edges,5,15,17,2,13,1
*edges,10,5,6,7,8,5,23,26,25,24,23
*edges,10,11,9,10,12,11,27,30,29,28,27          #   5
*edges,10,13,2,4,14,13,11,12,10,9,11
*edges,4,15,1,3,16
*edges,4,2,17,18,4
*edges,4,17,15,16,18
*edges,4,19,20,21,22                            #  10
*edges,4,20,19,22,21
*edges,4,23,24,25,26
*edges,4,27,28,29,30
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf east         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf top          ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      018    016  #   2 to over_e2e:ceiling_2
*surf bottom       ,FLOR    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      017    016  #   3 to under_off_e:ceiling_1
*surf frm_est_1    ,VERT    ,east         ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf frm_est_2    ,VERT    ,east_b       ,-        ,-        ,gl_frame                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf east_b       ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf se_ptn       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      012    018  #   7 to se_ptn:office_2_sth
*surf ne_ptn       ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      011    018  #   8 to ne_ptn:office_2_nor
*surf corid_b      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    008  #   9 to corid_b:passage_2
*surf ff_ptn_e     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      013    011  #  10 to ff_ptn_ee:office_e2e
*surf ff_ptn_ee    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      013    010  #  11 to ff_ptn_e:office_e2e
*surf gl_est_1     ,VERT    ,frm_est_1    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  12 external
*surf gl_est_2     ,VERT    ,frm_est_2    ,C-WINDOW ,CLOSED   ,double_glz               ,DC_8074_04nb     ,EXTERIOR     000    000  #  13 external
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
*base_list 1 3,    65.00 0                      # zone base list
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,40.0550,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1a window_frame  # block   1
*obs,40.1550,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1b window_frame  # block   2
*obs,40.2550,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1c window_frame  # block   3
*obs,40.3550,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1d window_frame  # block   4
*obs,40.4550,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1e window_frame  # block   5
*obs,40.5550,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1f window_frame  # block   6
*obs,40.6550,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1g window_frame  # block   7
*obs,40.7550,8.1000,10.2500,17.8000,0.0200,0.2000,90.00,1.00,wine1g window_frame  # block   8
*end_block
