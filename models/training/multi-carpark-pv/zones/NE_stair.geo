*Geometry 1.1,GEN,NE_stair                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 08:42:41 2024
NW_stair is the access stair adj Duke Street NE
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  54.50000  66.00000   0.00000
*vertex  47.00000  66.00000   0.00000
*vertex  47.00000  62.00000   0.00000
*vertex  54.50000  62.00000   0.00000
*vertex  54.50000  66.00000  34.70000           #   5
*vertex  47.00000  66.00000  34.70000
*vertex  47.00000  62.00000  34.70000
*vertex  54.50000  62.00000  34.70000
*vertex  54.50000  66.00000   3.80000
*vertex  54.50000  66.00000   7.60000           #  10
*vertex  54.50000  66.00000  11.40000
*vertex  54.50000  66.00000  15.20000
*vertex  54.50000  66.00000  19.00000
*vertex  54.50000  66.00000  22.80000
*vertex  54.50000  66.00000  26.60000           #  15
*vertex  54.50000  66.00000  30.40000
*vertex  47.00000  66.00000   3.80000
*vertex  47.00000  66.00000   7.60000
*vertex  47.00000  66.00000  11.40000
*vertex  47.00000  66.00000  15.20000           #  20
*vertex  47.00000  66.00000  19.00000
*vertex  47.00000  66.00000  22.80000
*vertex  47.00000  66.00000  26.60000
*vertex  47.00000  66.00000  30.40000
*vertex  47.00000  62.00000   3.80000           #  25
*vertex  47.00000  62.00000   7.60000
*vertex  47.00000  62.00000  11.40000
*vertex  47.00000  62.00000  15.20000
*vertex  47.00000  62.00000  19.00000
*vertex  47.00000  62.00000  22.80000           #  30
*vertex  47.00000  62.00000  26.60000
*vertex  47.00000  62.00000  30.40000
*vertex  54.50000  62.00000   3.80000
*vertex  54.50000  62.00000   7.60000
*vertex  54.50000  62.00000  11.40000           #  35
*vertex  54.50000  62.00000  15.20000
*vertex  54.50000  62.00000  19.00000
*vertex  54.50000  62.00000  22.80000
*vertex  54.50000  62.00000  26.60000
*vertex  54.50000  62.00000  30.40000           #  40
*vertex  47.00000  65.80000  30.60000
*vertex  47.00000  62.20000  30.60000
*vertex  47.00000  62.20000  34.50000
*vertex  47.00000  65.80000  34.50000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,17,9
*edges,4,2,3,25,17
*edges,4,3,4,33,25
*edges,4,4,1,9,33
*edges,4,5,6,7,8                                #   5
*edges,4,1,4,3,2
*edges,4,33,9,10,34
*edges,4,34,10,11,35
*edges,4,35,11,12,36
*edges,4,36,12,13,37                            #  10
*edges,4,37,13,14,38
*edges,4,38,14,15,39
*edges,4,39,15,16,40
*edges,4,40,16,5,8
*edges,4,9,17,18,10                             #  15
*edges,4,10,18,19,11
*edges,4,11,19,20,12
*edges,4,12,20,21,13
*edges,4,13,21,22,14
*edges,4,14,22,23,15                            #  20
*edges,4,15,23,24,16
*edges,4,16,24,6,5
*edges,4,17,25,26,18
*edges,4,18,26,27,19
*edges,4,19,27,28,20                            #  25
*edges,4,20,28,29,21
*edges,4,21,29,30,22
*edges,4,22,30,31,23
*edges,4,23,31,32,24
*edges,10,24,32,7,6,24,41,44,43,42,41           #  30
*edges,4,25,33,34,26
*edges,4,26,34,35,27
*edges,4,27,35,36,28
*edges,4,28,36,37,29
*edges,4,29,37,38,30                            #  35
*edges,4,30,38,39,31
*edges,4,31,39,40,32
*edges,4,32,40,8,7
*edges,4,41,42,43,44
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Nor_b2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      022    008  #   1 to Nor_b2:ground
*surf Wes_b2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      006    002  #   2 to Wes_b2:b2_north
*surf South_b2     ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      006    003  #   3 to South_b2:b2_north
*surf East_b2      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      006    004  #   4 to East_b2:b2_north
*surf Roof         ,CEIL    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Floor        ,FLOR    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      022    001  #   6 to Floor_NE:ground
*surf East_b1      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      008    004  #   7 to East_b2:b1_north
*surf East_0       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      009    004  #   8 to East_b2:g_north
*surf East_1       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      010    004  #   9 to East_b2:1_north
*surf East_2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      011    004  #  10 to East_b2:2_north
*surf East_3       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      012    004  #  11 to East_b2:3_north
*surf East_4       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      013    004  #  12 to East_b2:4_north
*surf East_5       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      014    004  #  13 to East_b2:5_north
*surf East_6       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  14 external
*surf Nor_b1       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      022    009  #  15 to Nor_b1:ground
*surf Nor_0        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  16 external
*surf Nor_1        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  17 external
*surf Nor_2        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  18 external
*surf Nor_3        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  19 external
*surf Nor_4        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  20 external
*surf Nor_5        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  21 external
*surf Nor_6        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  22 external
*surf West_b1      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      008    002  #  23 to Wes_b2:b1_north
*surf West_0       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      009    002  #  24 to Wes_b2:g_north
*surf West_1       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      010    002  #  25 to Wes_b2:1_north
*surf West_2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      011    002  #  26 to Wes_b2:2_north
*surf West_3       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      012    002  #  27 to Wes_b2:3_north
*surf West_4       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      013    002  #  28 to Wes_b2:4_north
*surf West_5       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      014    002  #  29 to Wes_b2:5_north
*surf West_6       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  30 external
*surf South_b1     ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      008    003  #  31 to South_b2:b1_north
*surf South_0      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      009    003  #  32 to South_b2:g_north
*surf South_1      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      010    003  #  33 to South_b2:1_north
*surf South_2      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      011    003  #  34 to South_b2:2_north
*surf South_3      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      012    003  #  35 to South_b2:3_north
*surf South_4      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      013    003  #  36 to South_b2:4_north
*surf South_5      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      014    003  #  37 to South_b2:5_north
*surf South_6      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  38 external
*surf stair_glz    ,VERT    ,West_6       ,C-WINDOW ,CLOSED   ,single_glaz              ,SCF8783_06nb     ,EXTERIOR     000    000  #  39 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 0 30.00 0                            # zone base
