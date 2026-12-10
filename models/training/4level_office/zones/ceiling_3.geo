*Geometry 1.1,GEN,ceiling_2                     #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:38 2024
ceiling_2 is the ceiling of the 2nd level
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000   8.00000  10.85000
*vertex  40.00000   8.00000  10.85000
*vertex  40.00000  26.00000  10.85000
*vertex  25.00000  26.00000  10.85000
*vertex  25.00000  14.00000  10.85000           #   5
*vertex  25.00000   8.00000  11.90000
*vertex  40.00000   8.00000  11.90000
*vertex  40.00000  26.00000  11.90000
*vertex  25.00000  26.00000  11.90000
*vertex  29.00000  14.00000  11.90000           #  10
*vertex  25.00000  14.00000  11.90000
*vertex  10.00000   8.00000  10.85000
*vertex  10.00000   8.00000  11.90000
*vertex  10.00000  26.00000  10.85000
*vertex  10.00000  26.00000  11.90000           #  15
*vertex  21.00000  20.00000  11.90000
*vertex  21.00000  14.00000  11.90000
*vertex  25.00000  20.00000  10.85000
*vertex  25.00000  20.00000  11.90000
*vertex  29.00000  20.00000  11.90000           #  20
*vertex  34.00000  14.00000  11.90000
*vertex  34.00000  20.00000  11.90000
*vertex  16.00000  14.00000  11.90000
*vertex  16.00000  20.00000  11.90000
*vertex  16.00000  14.00000  10.85000           #  25
*vertex  34.00000  14.00000  10.85000
*vertex  16.00000  20.00000  10.85000
*vertex  34.00000  20.00000  10.85000
*vertex  15.00000  13.00000  10.85000
*vertex  15.00000  21.00000  10.85000           #  30
*vertex  10.00000  16.00000  10.85000
*vertex  40.00000  16.00000  10.85000
*vertex  35.00000  21.00000  10.85000
*vertex  35.00000  13.00000  10.85000
*vertex  25.00000  13.00000  10.85000           #  35
*vertex  25.00000  21.00000  10.85000
*vertex  27.00000   8.00000  10.85000
*vertex  27.00000   8.00000  11.90000
*vertex  34.00000  16.00000  10.85000
*vertex  16.00000  16.00000  10.85000           #  40
*vertex  23.00000   8.00000  11.90000
# 
# tag, number of vertices followed by list of associated vert
*edges,6,1,37,2,7,38,6
*edges,5,2,32,3,8,7
*edges,4,3,4,9,8
*edges,11,6,38,7,8,9,19,20,22,21,10,11
*edges,5,12,1,6,41,13                           #   5
*edges,5,14,31,12,13,15
*edges,4,4,14,15,9
*edges,5,25,40,27,24,23
*edges,11,6,11,17,23,24,16,19,9,15,13,41
*edges,5,28,39,26,21,22                         #  10
*edges,5,5,25,23,17,11
*edges,5,26,5,11,10,21
*edges,5,27,18,19,16,24
*edges,5,18,28,22,20,19
*edges,5,29,12,31,14,30                         #  15
*edges,5,32,2,34,33,3
*edges,5,2,37,1,35,34
*edges,4,1,12,29,35
*edges,6,36,30,14,4,3,33
*edges,9,36,33,34,35,5,26,39,28,18              #  20
*edges,9,35,29,30,36,18,27,40,25,5
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf south_e      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf east         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf north_e      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf top_e        ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      005    007  #   4 to bottom:office_e_3
*surf south_w      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf west         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf north_w      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf east_c1      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    010  #   8 to east_c2:core_two
*surf top_w        ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      006    007  #   9 to bottom:office_w_3
*surf core_c2_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    008  #  10 to core_c2_b:core_two
*surf north_c2psw  ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    011  #  11 to north_c2wc:core_two
*surf north_c2pse  ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    012  #  12 to north_c2_c:core_two
*surf core_c2w_ap  ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    009  #  13 to core_c2w_a:core_two
*surf core_c2_ap   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      009    007  #  14 to core_c2_a:core_two
*surf over_w2w     ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      014    002  #  15 to top:office_w2w
*surf over_e2e     ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      013    002  #  16 to top:office_e2e
*surf over_se      ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      012    019  #  17 to top_e:office_2_sth
*surf over_sw      ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      012    001  #  18 to top:office_2_sth
*surf over_north   ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      011    002  #  19 to top:office_2_nor
*surf top_epag     ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      015    002  #  20 to top:passage_2
*surf top_wpag     ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      015    015  #  21 to top_w:passage_2
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 6 15 16 17 18 19 20,   432.00 0      # zone base list
