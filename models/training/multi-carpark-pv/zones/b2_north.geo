*Geometry 1.1,GEN,b2_north                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 08:43:34 2024
b2_north adjacent to Duke street basement 2
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   0.00000  65.99999   0.00000
*vertex  62.00000  66.00000   0.00000
*vertex  62.00000  26.00000   0.00000
*vertex   0.00000  26.00000   0.00000
*vertex  47.00000  66.00000   0.00000           #   5
*vertex  47.00000  62.00000   0.00000
*vertex  47.00000  62.00000   3.80000
*vertex  47.00000  66.00000   3.80000
*vertex  54.50000  62.00000   0.00000
*vertex  54.50000  62.00000   3.80000           #  10
*vertex  54.50000  66.00000   0.00000
*vertex  54.50000  66.00000   3.80000
*vertex  22.00000  55.00000   0.00000
*vertex  22.00000  26.00000   0.00000
*vertex  22.00000  55.00000   3.80000           #  15
*vertex  22.00000  26.00000   3.80000
*vertex  32.00000  55.00000   0.00000
*vertex  27.00000  55.00000   0.00000
*vertex  27.00000  55.00000   3.80000
*vertex  32.00000  55.00000   3.80000           #  20
*vertex  32.00000  26.00000   0.00000
*vertex  32.00000  26.00000   3.80000
*vertex   0.00000  65.99999   3.80000
*vertex  62.00000  66.00000   3.80000
*vertex  62.00000  26.00000   3.80000           #  25
*vertex   0.00000  26.00000   3.80000
*vertex  62.00000  58.00000   0.00000
*vertex  62.00000  50.00000   0.00000
*vertex  62.00000  42.00000   0.00000
*vertex  62.00000  34.00000   0.00000           #  30
*vertex  62.00000  58.00000   3.80000
*vertex  62.00000  50.00000   3.80000
*vertex  62.00000  42.00000   3.80000
*vertex  62.00000  34.00000   3.80000
*vertex   0.00000  57.99999   0.00000           #  35
*vertex   0.00000  49.99999   0.00000
*vertex   0.00000  41.99999   0.00000
*vertex   0.00000  34.00000   0.00000
*vertex   0.00000  57.99999   3.80000
*vertex   0.00000  49.99999   3.80000           #  40
*vertex   0.00000  41.99999   3.80000
*vertex   0.00000  34.00000   3.80000
*vertex  52.00000  26.00000   0.00000
*vertex  42.00000  26.00000   0.00000
*vertex  12.00000  26.00000   0.00000           #  45
*vertex  52.00000  26.00000   3.80000
*vertex  42.00000  26.00000   3.80000
*vertex  12.00000  26.00000   3.80000
# 
# tag, number of vertices followed by list of associated vert
*edges,24,1,5,6,9,11,2,27,28,29,30,3,43,44,21,17,18,13,14,45,4,38,37,36,35
*edges,4,6,5,8,7
*edges,4,9,6,7,10
*edges,4,11,9,10,12
*edges,3,14,13,15                               #   5
*edges,3,14,15,16
*edges,6,18,17,20,19,15,13
*edges,3,17,21,22
*edges,3,17,22,20
*edges,4,2,11,12,24                             #  10
*edges,4,5,1,23,8
*edges,12,1,35,36,37,38,4,26,42,41,40,39,23
*edges,6,4,45,14,16,48,26
*edges,8,21,44,43,3,25,46,47,22
*edges,4,3,30,34,25                             #  15
*edges,4,30,29,33,34
*edges,4,29,28,32,33
*edges,4,28,27,31,32
*edges,4,27,2,24,31
*edges,24,24,12,10,7,8,23,39,40,41,42,26,48,16,15,19,20,22,47,46,25,34,33,32,31  #  20
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf foundation   ,FLOR    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      022    006  #   1 to foundation_b:ground
*surf Wes_b2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      001    002  #   2 to Wes_b2:NE_stair
*surf South_b2     ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      001    003  #   3 to South_b2:NE_stair
*surf East_b2      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      001    004  #   4 to East_b2:NE_stair
*surf b2_slice_und ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      004    003  #   5 to b2_slice_und:ramps
*surf b2_slice_w   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      004    004  #   6 to b2_slice_w:ramps
*surf b2_north     ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      004    019  #   7 to b2_north:ramps
*surf b2_slice_u   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      004    035  #   8 to b2_slice_u:ramps
*surf b2_down      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      004    036  #   9 to b2_down:ramps
*surf fac_north_a  ,VERT    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      022    019  #  10 to fac_north_a:ground
*surf fac_north_b  ,VERT    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      022    020  #  11 to fac_north_b:ground
*surf fac_west     ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  12 external
*surf fict_a       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      007    008  #  13 to fict_a:b2_south
*surf fict_b       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      007    009  #  14 to fict_b:b2_south
*surf exit         ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  15 external
*surf fac_east_b   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  16 external
*surf fac_east_c   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  17 external
*surf fac_fic_d    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  18 external
*surf fac_east_e   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  19 external
*surf ceil_b2      ,CEIL    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      008    001  #  20 to foundation:b1_north
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable   6                   # list of surfs
12 15 16 17 18 19
# 
*insol_calc all_applicable   6                  # insolation sources
12 15 16 17 18 19
# 
*base_list 0 2160.00 0                          # zone base
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,-24.0000,10.0000,7.6000,4.0000,56.0000,28.0000,0.00,1.00,resid_w vertical_screen_brk  # block   1
*obs,-5.5000,-15.0000,7.6000,66.0000,4.0000,30.0000,0.00,1.00,resid_sou vertical_screen_brk  # block   2
*obs,82.0000,30.0000,0.0000,4.0000,32.0000,24.0000,0.00,1.00,historic concrete_screen  # block   3
*end_block
# 
# visual entities: *vis = visual blocks  *vis3 = visual 3 axis  *visp = visual polys  *vobject = named collection
*visual_start
*vis,62.0000,66.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_1a steel_struc  # visual   1
*vis,52.0000,66.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_1b steel_struc  # visual   2
*vis,42.0000,66.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_1c steel_struc  # visual   3
*vis,32.0000,66.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_1d steel_struc  # visual   4
*vis,22.0000,66.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_1e steel_struc  # visual   5
*vis,12.0000,66.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_1f steel_struc  # visual   6
*vis,0.4000,66.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_1g steel_struc  # visual   7
*vis,62.0000,58.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_2a steel_struc  # visual   8
*vis,62.0000,50.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_3a steel_struc  # visual   9
*vis,62.0000,42.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_4a steel_struc  # visual  10
*vis,62.0000,34.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_5a steel_struc  # visual  11
*vis,52.0000,50.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_3b steel_struc  # visual  12
*vis,52.0000,42.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_4b steel_struc  # visual  13
*vis,52.0000,34.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_5b steel_struc  # visual  14
*vis,42.0000,50.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_3c steel_struc  # visual  15
*vis,42.0000,42.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_4c steel_struc  # visual  16
*vis,42.0000,34.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_5c steel_struc  # visual  17
*vis,0.4000,58.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_2g steel_struc  # visual  18
*vis,0.4000,50.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_3g steel_struc  # visual  19
*vis,0.4000,42.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_4g steel_struc  # visual  20
*vis,0.4000,34.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_5g steel_struc  # visual  21
*vis,32.0000,55.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_2d steel_struc  # visual  22
*vis,22.0000,55.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_2e steel_struc  # visual  23
*vis,12.0000,50.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_3f steel_struc  # visual  24
*vis,12.0000,42.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_4f steel_struc  # visual  25
*vis,12.0000,34.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_5f steel_struc  # visual  26
*end_visual
