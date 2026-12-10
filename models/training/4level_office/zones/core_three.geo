*Geometry 1.1,GEN,core_two                      #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:31:49 2024
core_two is core zone of 2nd level of office building
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000  20.00000   8.05000
*vertex  25.00000  20.00000  10.85000
*vertex  34.00000  20.00000   8.05000
*vertex  34.00000  20.00000  10.85000
*vertex  34.00000  14.00000   8.05000           #   5
*vertex  34.00000  14.00000  10.85000
*vertex  25.00000  14.00000   8.05000
*vertex  25.00000  14.00000  10.85000
*vertex  16.00000  20.00000   8.05000
*vertex  16.00000  20.00000  10.85000           #  10
*vertex  16.00000  14.00000   8.05000
*vertex  16.00000  14.00000  10.85000
*vertex  34.00000  20.00000  11.90000
*vertex  25.00000  20.00000  11.90000
*vertex  34.00000  14.00000  11.90000           #  15
*vertex  16.00000  20.00000  11.90000
*vertex  16.00000  14.00000  11.90000
*vertex  25.00000  14.00000  11.90000
*vertex  21.00000  14.00000   8.05000
*vertex  29.00000  14.00000   8.05000           #  20
*vertex  29.00000  20.00000   8.05000
*vertex  21.00000  20.00000   8.05000
*vertex  29.00000  14.00000  11.90000
*vertex  21.00000  14.00000  11.90000
*vertex  21.00000  20.00000  11.90000           #  25
*vertex  29.00000  20.00000  11.90000
# 
# tag, number of vertices followed by list of associated vert
*edges,5,3,21,1,2,4
*edges,4,5,3,4,6
*edges,5,7,20,5,6,8
*edges,5,1,22,9,10,2
*edges,4,9,11,12,10                             #   5
*edges,5,11,19,7,8,12
*edges,5,4,2,14,26,13
*edges,4,6,4,13,15
*edges,5,2,10,16,25,14
*edges,4,10,12,17,16                            #  10
*edges,5,12,8,18,24,17
*edges,5,8,6,15,23,18
*edges,4,5,20,21,3
*edges,4,17,24,25,16
*edges,6,7,19,22,1,21,20                        #  15
*edges,4,19,11,9,22
*edges,6,18,23,26,14,25,24
*edges,4,23,15,13,26
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf ptn_core_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    004  #   1 to ptn_core_a:passage_2
*surf ptn_cor_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    005  #   2 to ptn_cor_b:passage_2
*surf north_2      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    001  #   3 to north_2:passage_2
*surf ptn_d        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    013  #   4 to ptn_core_aw:passage_2
*surf ptn_e        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    011  #   5 to ptn_cor_bw:passage_2
*surf ptn_f        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      015    010  #   6 to north_2w:passage_2
*surf core_c2_a    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      018    014  #   7 to core_c2_ap:ceiling_2
*surf core_c2_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      018    010  #   8 to core_c2_b:ceiling_2
*surf core_c2w_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      018    013  #   9 to core_c2w_ap:ceiling_2
*surf east_c2      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      018    008  #  10 to east_c1:ceiling_2
*surf north_c2wc   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      018    011  #  11 to north_c2psw:ceiling_2
*surf north_c2_c   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      018    012  #  12 to north_c2pse:ceiling_2
*surf base_e       ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      017    023  #  13 to core3_be:ceiling_1
*surf top          ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      006    016  #  14 to top_core3w:office_w_3
*surf base_cor2    ,FLOR    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      008    014  #  15 to top:core_one
*surf base_w       ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      017    022  #  16 to base_w:ceiling_1
*surf base_core_t  ,CEIL    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      010    008  #  17 to base:core_top
*surf top_e        ,CEIL    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      005    016  #  18 to top_e:office_e_3
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 3 15 16 13,   108.00 2               # zone base list
