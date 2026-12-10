*Geometry 1.1,GEN,ceiling_1                     #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:32:33 2024
ceiling_1 describes the ceiling over level 1
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000   8.00000   7.00000
*vertex  40.00000   8.00000   7.00000
*vertex  40.00000  26.00000   7.00000
*vertex  25.00000  26.00000   7.00000
*vertex  29.00000  14.00000   7.00000           #   5
*vertex  25.00000  14.00000   7.00000
*vertex  25.00000   8.00000   8.05000
*vertex  40.00000   8.00000   8.05000
*vertex  40.00000  26.00000   8.05000
*vertex  25.00000  26.00000   8.05000           #  10
*vertex  29.00000  14.00000   8.05000
*vertex  25.00000  14.00000   8.05000
*vertex  10.00000   8.00000   7.00000
*vertex  10.00000   8.00000   8.05000
*vertex  10.00000  26.00000   7.00000           #  15
*vertex  10.00000  26.00000   8.05000
*vertex  21.00000  20.00000   7.00000
*vertex  21.00000  20.00000   8.05000
*vertex  21.00000  14.00000   7.00000
*vertex  21.00000  14.00000   8.05000           #  20
*vertex  25.00000  20.00000   7.00000
*vertex  29.00000  20.00000   7.00000
*vertex  25.00000  20.00000   8.05000
*vertex  29.00000  20.00000   8.05000
*vertex  10.00000  16.00000   8.05000           #  25
*vertex  15.00000  21.00000   8.05000
*vertex  15.00000  13.00000   8.05000
*vertex  35.00000  13.00000   8.05000
*vertex  35.00000  21.00000   8.05000
*vertex  40.00000  16.00000   8.05000           #  30
*vertex  25.00000  13.00000   8.05000
*vertex  25.00000  21.00000   8.05000
*vertex  16.00000  20.00000   8.05000
*vertex  16.00000  14.00000   8.05000
*vertex  34.00000  14.00000   8.05000           #  35
*vertex  34.00000  20.00000   8.05000
*vertex  26.00000   8.00000   7.00000
*vertex  26.00000   8.00000   8.05000
*vertex  24.00000   8.00000   7.00000
*vertex  24.00000   8.00000   8.05000           #  40
*vertex  16.00000  19.00000   8.05000
*vertex  35.00000  14.00000   8.05000
# 
# tag, number of vertices followed by list of associated vert
*edges,6,1,37,2,8,38,7
*edges,5,2,3,9,30,8
*edges,4,3,4,10,9
*edges,4,5,6,12,11
*edges,9,1,6,5,22,21,4,3,2,37                   #   5
*edges,6,13,39,1,7,40,14
*edges,5,15,13,14,25,16
*edges,4,4,15,16,10
*edges,4,19,17,18,20
*edges,4,6,19,20,12                             #  10
*edges,9,6,1,39,13,15,4,21,17,19
*edges,4,21,22,24,23
*edges,4,22,5,11,24
*edges,4,17,21,23,18
*edges,5,25,14,27,26,16                         #  15
*edges,6,29,42,28,8,30,9
*edges,5,7,31,27,14,40
*edges,5,7,38,8,28,31
*edges,6,10,16,26,32,29,9
*edges,11,27,31,12,20,34,41,33,18,23,32,26      #  20
*edges,11,28,42,29,32,23,24,36,35,11,12,31
*edges,5,34,20,18,33,41
*edges,4,11,35,36,24
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf south_e      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf east         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf north_e      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf north_c1_c   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      008    012  #   4 to north_c1_c:core_one
*surf ovr_off_e    ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      003    006  #   5 to top:office_e_1
*surf south_w      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf west         ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf north_w      ,VERT    ,-            ,-        ,-        ,ext_wall                 ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf east_c1      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      008    010  #   9 to east_c1:core_one
*surf north_c1     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      008    011  #  10 to north_c1:core_one
*surf ovr_off_w    ,FLOR    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      004    006  #  11 to top:office_w_1
*surf core_c1_a    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      008    007  #  12 to core_c1_a:core_one
*surf core_c1_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      008    008  #  13 to core_c1_b:core_one
*surf core_c1w_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      008    009  #  14 to core_c1w_a:core_one
*surf under_off_w  ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      014    003  #  15 to bottom:office_w2w
*surf under_off_e  ,CEIL    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      013    003  #  16 to bottom:office_e2e
*surf under_off_sw ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      012    002  #  17 to bottom:office_2_sth
*surf under_off_se ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      012    020  #  18 to base_east:office_2_sth
*surf under_north  ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      011    003  #  19 to bottom:office_2_nor
*surf bottom_wp2   ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      015    016  #  20 to bottom_w:passage_2
*surf bottom_ep2   ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      015    003  #  21 to bottom:passage_2
*surf base_w       ,CEIL    ,bottom_wp2   ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      009    016  #  22 to base_w:core_two
*surf core3_be     ,CEIL    ,bottom_ep2   ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      009    013  #  23 to base_e:core_two
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 2 5 11,   492.00 0                   # zone base list
