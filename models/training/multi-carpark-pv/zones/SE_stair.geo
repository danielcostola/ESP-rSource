*Geometry 1.1,GEN,SE_stair                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 08:43:04 2024
SE_stair is the access stair south east corner
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  54.50000   4.00000   0.00000
*vertex  47.00001   4.00000   0.00000
*vertex  47.00001   0.00000   0.00000
*vertex  54.50001   0.00000   0.00000
*vertex  54.50000   4.00000  34.70000           #   5
*vertex  47.00001   4.00000  34.70000
*vertex  47.00001   0.00000  34.70000
*vertex  54.50001   0.00000  34.70000
*vertex  54.50000   4.00000   3.80000
*vertex  54.50000   4.00000   7.60000           #  10
*vertex  54.50000   4.00000  11.40000
*vertex  54.50000   4.00000  15.20000
*vertex  54.50000   4.00000  19.00000
*vertex  54.50000   4.00000  22.80000
*vertex  54.50000   4.00000  26.60000           #  15
*vertex  54.50000   4.00000  30.40000
*vertex  47.00001   4.00000   3.80000
*vertex  47.00001   4.00000   7.60000
*vertex  47.00001   4.00000  11.40000
*vertex  47.00001   4.00000  15.20000           #  20
*vertex  47.00001   4.00000  19.00000
*vertex  47.00001   4.00000  22.80000
*vertex  47.00001   4.00000  26.60000
*vertex  47.00001   4.00000  30.40000
*vertex  47.00001   0.00000   3.80000           #  25
*vertex  47.00001   0.00000   7.60000
*vertex  47.00001   0.00000  11.40000
*vertex  47.00001   0.00000  15.20000
*vertex  47.00001   0.00000  19.00000
*vertex  47.00001   0.00000  22.80000           #  30
*vertex  47.00001   0.00000  26.60000
*vertex  47.00001   0.00000  30.40000
*vertex  54.50001   0.00000   3.80000
*vertex  54.50001   0.00000   7.60000
*vertex  54.50001   0.00000  11.40000           #  35
*vertex  54.50001   0.00000  15.20000
*vertex  54.50001   0.00000  19.00000
*vertex  54.50001   0.00000  22.80000
*vertex  54.50001   0.00000  26.60000
*vertex  54.50001   0.00000  30.40000           #  40
*vertex  47.00001   3.80000  30.60000
*vertex  47.00001   0.20000  30.60000
*vertex  47.00001   0.20000  34.50000
*vertex  47.00001   3.80000  34.50000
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
*surf Nor_b2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      007    004  #   1 to Nor_b2:b2_south
*surf Wes_b2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      007    005  #   2 to Wes_b2:b2_south
*surf South_b2     ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,GROUND       001    000  #   3 ground profile  1
*surf East_b2      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      007    003  #   4 to East_b2:b2_south
*surf Roof         ,CEIL    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Floor        ,FLOR    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      022    002  #   6 to Floor:ground
*surf East_b1      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      015    003  #   7 to East_b2:b1_south
*surf East_0       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      016    003  #   8 to East_b2:g_south
*surf East_1       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      017    003  #   9 to East_b2:1_south
*surf East_2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      018    003  #  10 to East_b2:2_south
*surf East_3       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      019    003  #  11 to East_b2:3_south
*surf East_4       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      020    003  #  12 to East_b2:4_south
*surf East_5       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      021    003  #  13 to East_b2:5_south
*surf East_6       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  14 external
*surf Nor_b1       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      015    004  #  15 to Nor_b2:b1_south
*surf Nor_0        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      016    004  #  16 to Nor_b2:g_south
*surf Nor_1        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      017    004  #  17 to Nor_b2:1_south
*surf Nor_2        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      018    004  #  18 to Nor_b2:2_south
*surf Nor_3        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      019    004  #  19 to Nor_b2:3_south
*surf Nor_4        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      020    004  #  20 to Nor_b2:4_south
*surf Nor_5        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      021    004  #  21 to Nor_b2:5_south
*surf Nor_6        ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  22 external
*surf West_b1      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      015    005  #  23 to Wes_b2:b1_south
*surf West_0       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      016    005  #  24 to Wes_b2:g_south
*surf West_1       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      017    005  #  25 to Wes_b2:1_south
*surf West_2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      018    005  #  26 to Wes_b2:2_south
*surf West_3       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      019    005  #  27 to Wes_b2:3_south
*surf West_4       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      020    005  #  28 to Wes_b2:4_south
*surf West_5       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      021    005  #  29 to Wes_b2:5_south
*surf West_6       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  30 external
*surf South_b1     ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  31 external
*surf South_0      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  32 external
*surf South_1      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  33 external
*surf South_2      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  34 external
*surf South_3      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  35 external
*surf South_4      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  36 external
*surf South_5      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  37 external
*surf South_6      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,EXTERIOR     000    000  #  38 external
*surf glaze        ,VERT    ,West_6       ,C-WINDOW ,CLOSED   ,single_glaz              ,SCF8783_06nb     ,EXTERIOR     000    000  #  39 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable  13                   # list of surfs
5 14 22 30 31 32 33 34 35 36 37 38 39
# 
*insol_calc all_applicable   1                  # insolation sources
39
# 
*base_list 0 30.00 0                            # zone base
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,-24.0000,10.0000,7.6000,4.0000,56.0000,28.0000,0.00,1.00,resid_w vertical_screen_brk  # block   1
*obs,-5.5000,-15.0000,7.6000,66.0000,4.0000,30.0000,0.00,1.00,resid_sou vertical_screen_brk  # block   2
*obs,47.0000,0.0000,34.8000,7.0000,4.0000,0.3000,0.00,1.00,se_st_rf concrete_slab  # block   3
*end_block
