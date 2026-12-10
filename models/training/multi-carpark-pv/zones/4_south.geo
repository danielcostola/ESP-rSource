*Geometry 1.1,GEN,4_south                       #  tag file-version, file-format, zone-name
*date Tue Sep 17 08:44:56 2024
4_south is level 4 south portion
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  62.00000  18.00000  22.80000
*vertex  62.00000  18.00000  26.60000
*vertex  62.00001   0.00000  22.80000
*vertex  62.00001   0.00000  26.60000
*vertex  54.50001   0.00000  22.80000           #   5
*vertex  54.50000   4.00000  22.80000
*vertex  54.50000   4.00000  26.60000
*vertex  54.50001   0.00000  26.60000
*vertex  47.00001   4.00000  22.80000
*vertex  47.00001   4.00000  26.60000           #  10
*vertex  47.00001   0.00000  22.80000
*vertex  47.00001   0.00000  26.60000
*vertex   7.50000  10.00000  22.80000
*vertex   0.00000  10.00000  22.80000
*vertex   0.00000  10.00000  26.60000           #  15
*vertex   7.50000  10.00000  26.60000
*vertex   7.50001  -0.00001  22.80000
*vertex   7.50001  -0.00001  26.60000
*vertex   0.00000  26.00000  22.80000
*vertex  12.00000  26.00000  22.80000           #  20
*vertex  22.00000  26.00000  22.80000
*vertex  22.00000  26.00000  26.60000
*vertex  12.00000  26.00000  26.60000
*vertex   0.00000  26.00000  26.60000
*vertex  32.00000  26.00000  22.80000           #  25
*vertex  42.00000  26.00000  22.80000
*vertex  52.00000  26.00000  22.80000
*vertex  62.00000  26.00000  22.80000
*vertex  62.00000  26.00000  26.60000
*vertex  52.00000  26.00000  26.60000           #  30
*vertex  42.00000  26.00000  26.60000
*vertex  32.00000  26.00000  26.60000
# 
# tag, number of vertices followed by list of associated vert
*edges,16,19,20,21,25,26,27,28,1,3,5,6,9,11,17,13,14
*edges,4,3,1,2,4
*edges,4,6,5,8,7
*edges,4,9,6,7,10
*edges,4,11,9,10,12                             #   5
*edges,4,14,13,16,15
*edges,4,13,17,18,16
*edges,6,20,19,24,23,22,21
*edges,8,26,25,32,31,30,29,28,27
*edges,16,29,30,31,32,22,23,24,15,16,18,12,10,7,8,4,2  #  10
*edges,4,25,21,22,32
*edges,4,19,14,15,24
*edges,4,17,11,12,18
*edges,4,5,3,4,8
*edges,4,1,28,29,2                              #  15
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf floor        ,FLOR    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      019    010  #   1 to ceil_b2:3_south
*surf fac_east_a   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #   2 external
*surf East_b2      ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      002    012  #   3 to East_4:SE_stair
*surf Nor_b2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      002    020  #   4 to Nor_4:SE_stair
*surf Wes_b2       ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      002    028  #   5 to West_4:SE_stair
*surf Nor_b2_lft   ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      003    020  #   6 to Nor_4:SW_lift_st
*surf East_b2_lft  ,VERT    ,-            ,-        ,-        ,stair_block_wl           ,OPAQUE           ,ANOTHER      003    012  #   7 to East_4:SW_lift_st
*surf fict_a       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      013    013  #   8 to fict_a:4_north
*surf fict_b       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      013    014  #   9 to fict_b:4_north
*surf ceil_b2      ,CEIL    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      021    001  #  10 to floor:5_south
*surf to_ramp      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      004    033  #  11 to 4_south:ramps
*surf fac_west     ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  12 external
*surf fac_south_a  ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  13 external
*surf fac_south_b  ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  14 external
*surf fac_east2    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #  15 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable   5                   # list of surfs
2 12 13 14 15
# 
*insol_calc all_applicable   5                  # insolation sources
2 12 13 14 15
# 
*base_list 0 1507.00 0                          # zone base
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,-24.0000,10.0000,7.6000,4.0000,56.0000,28.0000,0.00,1.00,resid_w vertical_screen_brk  # block   1
*obs,-5.5000,-15.0000,7.6000,66.0000,4.0000,30.0000,0.00,1.00,resid_sou vertical_screen_brk  # block   2
*end_block
# 
# visual entities: *vis = visual blocks  *vis3 = visual 3 axis  *visp = visual polys  *vobject = named collection
*visual_start
*vis,62.0000,26.0000,0.0000,0.4000,0.4000,30.3000,180.00,1.00,col_6a steel_struc  # visual   1
*vis,0.0000,0.0000,22.6000,10.0000,26.0000,0.2000,0.00,1.00,slab_w concrete_slab  # visual   2
*vis,54.5000,0.0000,22.6000,7.5000,26.0000,0.2000,0.00,1.00,slab_e concrete_slab  # visual   3
*vis,61.5000,0.0000,22.0000,0.4000,26.0000,0.6000,0.00,1.00,beam_a steel_struc  # visual   4
*vis,51.5000,0.0000,22.0000,0.4000,26.0000,0.6000,0.00,1.00,beam_b steel_struc  # visual   5
*vis,41.5000,0.0000,22.0000,0.4000,26.0000,0.6000,0.00,1.00,beam_c steel_struc  # visual   6
*vis,31.5000,0.0000,22.0000,0.4000,26.0000,0.6000,0.00,1.00,beam_d steel_struc  # visual   7
*vis,21.5000,0.0000,22.0000,0.4000,26.0000,0.6000,0.00,1.00,beam_e steel_struc  # visual   8
*vis,11.5000,0.0000,22.0000,0.4000,26.0000,0.6000,0.00,1.00,beam_f steel_struc  # visual   9
*vis,0.5000,0.0000,22.0000,0.4000,26.0000,0.6000,0.00,1.00,beam_g steel_struc  # visual  10
*end_visual
