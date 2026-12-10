*Geometry 1.1,GEN,core_top                      #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:31:54 2024
core_top is the core at the top level
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  25.00000  20.00000  11.90000
*vertex  29.00000  20.00000  11.90000
*vertex  29.00000  20.00000  14.70000
*vertex  25.00000  20.00000  14.70000
*vertex  29.00000  14.00000  11.90000           #   5
*vertex  29.00000  14.00000  14.70000
*vertex  25.00000  14.00000  11.90000
*vertex  25.00000  14.00000  14.70000
*vertex  21.00000  20.00000  11.90000
*vertex  21.00000  20.00000  14.70000           #  10
*vertex  21.00000  14.00000  11.90000
*vertex  21.00000  14.00000  14.70000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,4,3
*edges,4,5,2,3,6
*edges,4,7,5,6,8
*edges,4,1,9,10,4
*edges,4,9,11,12,10                             #   5
*edges,4,11,7,8,12
*edges,6,8,6,3,4,10,12
*edges,6,5,7,11,9,1,2
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf ptn_core_a   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      005    014  #   1 to ptn_core_a:office_e_3
*surf ptn_cor_b    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      005    015  #   2 to ptn_cor_b:office_e_3
*surf ptn_f        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      005    004  #   3 to north_2:office_e_3
*surf ptn_core_c   ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      006    014  #   4 to ptn_core_a:office_w_3
*surf ptn_cor_d    ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      006    015  #   5 to ptn_cor_b:office_w_3
*surf ptn_e        ,VERT    ,-            ,-        ,-        ,partn_ltw                ,OPAQUE           ,ANOTHER      006    004  #   6 to north_2:office_w_3
*surf core_top     ,CEIL    ,-            ,-        ,-        ,ceiling_dr               ,OPAQUE           ,ANOTHER      019    009  #   7 to core_top:roof
*surf base         ,FLOR    ,-            ,-        ,-        ,inter_flrev              ,OPAQUE           ,ANOTHER      009    017  #   8 to base_core_t:core_two
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 8,    48.00 2                      # zone base list
