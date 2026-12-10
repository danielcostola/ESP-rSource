*Geometry 1.1,GEN,core_one                      #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:31:44 2024
core_mid is the core at the first level
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000  20.00000   4.20000
*vertex  25.00000  20.00000   7.00000
*vertex  29.00000  20.00000   4.20000
*vertex  29.00000  20.00000   7.00000
*vertex  29.00000  14.00000   4.20000           #   5
*vertex  29.00000  14.00000   7.00000
*vertex  25.00000  14.00000   4.20000
*vertex  25.00000  14.00000   7.00000
*vertex  21.00000  20.00000   4.20000
*vertex  21.00000  20.00000   7.00000           #  10
*vertex  21.00000  14.00000   4.20000
*vertex  21.00000  14.00000   7.00000
*vertex  29.00000  20.00000   8.05000
*vertex  25.00000  20.00000   8.05000
*vertex  29.00000  14.00000   8.05000           #  15
*vertex  21.00000  20.00000   8.05000
*vertex  21.00000  14.00000   8.05000
*vertex  25.00000  14.00000   8.05000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,3,1,2,4
*edges,4,5,3,4,6
*edges,4,7,5,6,8
*edges,4,1,9,10,2
*edges,4,9,11,12,10                             #   5
*edges,4,11,7,8,12
*edges,4,4,2,14,13
*edges,4,6,4,13,15
*edges,4,2,10,16,14
*edges,4,10,12,17,16                            #  10
*edges,4,12,8,18,17
*edges,4,8,6,15,18
*edges,6,5,7,11,9,1,3
*edges,6,17,18,15,13,14,16
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf ptn_core_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      003    014  #   1 to ptn_core_a:office_e_1
*surf ptn_cor_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      003    015  #   2 to ptn_cor_b:office_e_1
*surf north_e1     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      003    004  #   3 to north_2:office_e_1
*surf ptn_d        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      004    014  #   4 to ptn_core_a:office_w_1
*surf ptn_e        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      004    015  #   5 to ptn_cor_b:office_w_1
*surf ptn_f        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      004    004  #   6 to north_2:office_w_1
*surf core_c1_a    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      017    012  #   7 to core_c1_a:ceiling_1
*surf core_c1_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      017    013  #   8 to core_c1_b:ceiling_1
*surf core_c1w_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      017    014  #   9 to core_c1w_a:ceiling_1
*surf east_c1      ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      017    009  #  10 to east_c1:ceiling_1
*surf north_c1     ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      017    010  #  11 to north_c1:ceiling_1
*surf north_c1_c   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      017    004  #  12 to north_c1_c:ceiling_1
*surf base         ,FLOR    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      007    017  #  13 to upper_at_slb:entry_core
*surf top          ,CEIL    ,-            ,-        ,-        ,inter_flr                ,OPAQUE           ,ANOTHER      009    015  #  14 to base_cor2:core_two
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 13,    48.00 2                     # zone base list
