*Geometry 1.1,GEN,ramps                         #  tag file-version, file-format, zone-name
*date Tue Sep 17 08:43:21 2024
ramps are the up and down vehicle ramps
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex  32.00000  55.00000   0.00000
*vertex  27.00000  55.00000   0.00000
*vertex  22.00000  55.00000   0.00000
*vertex  22.00000  26.00000   0.00000
*vertex  27.00000  26.00000   0.00000           #   5
*vertex  32.00000  26.00000   0.00000
*vertex  32.00000  55.00000  30.40000
*vertex  27.00000  55.00000  30.40000
*vertex  22.00000  55.00000  30.40000
*vertex  22.00000  26.00000  30.40000           #  10
*vertex  27.00000  26.00000  30.40000
*vertex  32.00000  26.00000  30.40000
*vertex  32.00000  55.00000   3.80000
*vertex  32.00000  55.00000   7.60000
*vertex  32.00000  55.00000  11.40000           #  15
*vertex  32.00000  55.00000  15.20000
*vertex  32.00000  55.00000  19.00000
*vertex  32.00000  55.00000  22.80000
*vertex  32.00000  55.00000  26.60000
*vertex  27.00000  55.00000   3.80000           #  20
*vertex  27.00000  55.00000   7.60000
*vertex  27.00000  55.00000  11.40000
*vertex  27.00000  55.00000  15.20000
*vertex  27.00000  55.00000  19.00000
*vertex  27.00000  55.00000  22.80000           #  25
*vertex  27.00000  55.00000  26.60000
*vertex  22.00000  55.00000   3.80000
*vertex  22.00000  55.00000   7.60000
*vertex  22.00000  55.00000  11.40000
*vertex  22.00000  55.00000  15.20000           #  30
*vertex  22.00000  55.00000  19.00000
*vertex  22.00000  55.00000  22.80000
*vertex  22.00000  55.00000  26.60000
*vertex  22.00000  26.00000   3.80000
*vertex  22.00000  26.00000   7.60000           #  35
*vertex  22.00000  26.00000  11.40000
*vertex  22.00000  26.00000  15.20000
*vertex  22.00000  26.00000  19.00000
*vertex  22.00000  26.00000  22.80000
*vertex  22.00000  26.00000  26.60000           #  40
*vertex  27.00000  26.00000   3.80000
*vertex  27.00000  26.00000   7.60000
*vertex  27.00000  26.00000  11.40000
*vertex  27.00000  26.00000  15.20000
*vertex  27.00000  26.00000  19.00000           #  45
*vertex  27.00000  26.00000  22.80000
*vertex  27.00000  26.00000  26.60000
*vertex  32.00000  26.00000   3.80000
*vertex  32.00000  26.00000   7.60000
*vertex  32.00000  26.00000  11.40000           #  50
*vertex  32.00000  26.00000  15.20000
*vertex  32.00000  26.00000  19.00000
*vertex  32.00000  26.00000  22.80000
*vertex  32.00000  26.00000  26.60000
# 
# tag, number of vertices followed by list of associated vert
*edges,6,7,8,9,10,11,12
*edges,6,1,6,5,4,3,2
*edges,3,3,4,27
*edges,3,27,4,34
*edges,3,27,34,28                               #   5
*edges,3,28,34,35
*edges,3,28,35,29
*edges,3,29,35,36
*edges,3,29,36,30
*edges,3,30,36,37                               #  10
*edges,3,30,37,31
*edges,3,31,37,38
*edges,3,31,38,32
*edges,3,32,38,39
*edges,3,32,39,33                               #  15
*edges,3,33,39,40
*edges,3,33,40,9
*edges,3,9,40,10
*edges,6,1,2,3,27,20,13
*edges,6,13,20,27,28,21,14                      #  20
*edges,6,14,21,28,29,22,15
*edges,6,15,22,29,30,23,16
*edges,6,16,23,30,31,24,17
*edges,6,17,24,31,32,25,18
*edges,6,18,25,32,33,26,19                      #  25
*edges,6,19,26,33,9,8,7
*edges,6,4,5,6,48,41,34
*edges,6,34,41,48,49,42,35
*edges,6,35,42,49,50,43,36
*edges,6,36,43,50,51,44,37                      #  30
*edges,6,37,44,51,52,45,38
*edges,6,38,45,52,53,46,39
*edges,6,39,46,53,54,47,40
*edges,6,40,47,54,12,11,10
*edges,3,6,1,48                                 #  35
*edges,3,48,1,13
*edges,3,48,13,49
*edges,3,49,13,14
*edges,3,49,14,50
*edges,3,50,14,15                               #  40
*edges,3,50,15,51
*edges,3,51,15,16
*edges,3,51,16,52
*edges,3,52,16,17
*edges,3,52,17,53                               #  45
*edges,3,53,17,18
*edges,3,53,18,54
*edges,3,54,18,19
*edges,3,54,19,12
*edges,3,12,19,7                                #  50
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Top-7        ,CEIL    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,EXTERIOR     000    000  #   1 external
*surf Base-8       ,FLOR    ,-            ,-        ,-        ,concrete_slab            ,OPAQUE           ,ANOTHER      022    004  #   2 to Base-8:ground
*surf b2_slice_und ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      006    005  #   3 to b2_slice_und:b2_north
*surf b2_slice_w   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      006    006  #   4 to b2_slice_w:b2_north
*surf b1_slice_und ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      008    005  #   5 to b2_slice_und:b1_north
*surf b1_slice_w   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      008    006  #   6 to b2_slice_w:b1_north
*surf g_slice_und  ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      009    005  #   7 to b2_slice_und:g_north
*surf g_slice_w    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      009    006  #   8 to b2_slice_w:g_north
*surf 1_slice_und  ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      010    005  #   9 to b2_slice_und:1_north
*surf 1_slice_w    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      010    006  #  10 to b2_slice_w:1_north
*surf 2+slice_und  ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      011    005  #  11 to b2_slice_und:2_north
*surf 2_slice_w    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      011    006  #  12 to b2_slice_w:2_north
*surf 3_slice_und  ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      012    005  #  13 to b2_slice_und:3_north
*surf 3_slice_w    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      012    006  #  14 to b2_slice_w:3_north
*surf 4_slice_und  ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      013    005  #  15 to b2_slice_und:4_north
*surf 4_slice_w    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      013    006  #  16 to b2_slice_w:4_north
*surf 5_slice_und  ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      014    005  #  17 to b2_slice_und:5_north
*surf 5_slice_w    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      014    006  #  18 to b2_slice_w:5_north
*surf b2_north     ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      006    007  #  19 to b2_north:b2_north
*surf b1_north     ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      008    007  #  20 to b2_north:b1_north
*surf g_north      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      009    007  #  21 to b2_north:g_north
*surf 1_north      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      010    007  #  22 to b2_north:1_north
*surf 2_north      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      011    007  #  23 to b2_north:2_north
*surf 3_north      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      012    007  #  24 to b2_north:3_north
*surf 4_north      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      013    007  #  25 to b2_north:4_north
*surf 5_north      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      014    007  #  26 to b2_north:5_north
*surf b2_south     ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      007    011  #  27 to to_ramp:b2_south
*surf b1_south     ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      015    011  #  28 to to_ramp:b1_south
*surf g_south      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      016    011  #  29 to to_ramp:g_south
*surf 1_south      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      017    011  #  30 to to_ramp:1_south
*surf 2_south      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      018    011  #  31 to to_ramp:2_south
*surf 3_south      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      019    011  #  32 to to_ramp:3_south
*surf 4_south      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      020    011  #  33 to to_ramp:4_south
*surf 5_south      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      021    011  #  34 to to_ramp:5_south
*surf b2_slice_u   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      006    008  #  35 to b2_slice_u:b2_north
*surf b2_down      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      006    009  #  36 to b2_down:b2_north
*surf b1_slice_u   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      008    008  #  37 to b2_slice_u:b1_north
*surf b1_down      ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      008    009  #  38 to b2_down:b1_north
*surf g_slice_u    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      009    008  #  39 to b2_slice_u:g_north
*surf g_down       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      009    009  #  40 to b2_down:g_north
*surf 1_slice_u    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      010    008  #  41 to b2_slice_u:1_north
*surf 1_down       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      010    009  #  42 to b2_down:1_north
*surf 2_slice_u    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      011    008  #  43 to b2_slice_u:2_north
*surf 2_down       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      011    009  #  44 to b2_down:2_north
*surf 3_slice_u    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      012    008  #  45 to b2_slice_u:3_north
*surf 3_down       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      012    009  #  46 to b2_down:3_north
*surf 4_slice_u    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      013    008  #  47 to b2_slice_u:4_north
*surf 4_down       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      013    009  #  48 to b2_down:4_north
*surf 5_slice_u    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      014    008  #  49 to b2_slice_u:5_north
*surf 5_down       ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      014    009  #  50 to b2_down:5_north
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 0 290.00 0                           # zone base
# 
# visual entities: *vis = visual blocks  *vis3 = visual 3 axis  *visp = visual polys  *vobject = named collection
*visual_start
*visp,8,6,0.00,b2_ramp_up concrete_slab  # visual   1 coords follow:
22.0000,26.0000,-0.1500,26.0000,26.0000,-0.1500,26.0000,55.0000,3.6000,22.0000,55.0000,3.6000  # 1-4 
22.0000,26.0000,0.0500,26.0000,26.0000,0.0500,26.0000,55.0000,3.8000,22.0000,55.0000,3.8000  # 5-8 
*visp,8,6,0.00,b1_ramp_up concrete_slab  # visual   2 coords follow:
22.0000,26.0000,3.6500,26.0000,26.0000,3.6500,26.0000,55.0000,7.4000,22.0000,55.0000,7.4000  # 1-4 
22.0000,26.0000,3.8500,26.0000,26.0000,3.8500,26.0000,55.0000,7.6000,22.0000,55.0000,7.6000  # 5-8 
*visp,8,6,0.00,g_ramp_up concrete_slab  # visual   3 coords follow:
22.0000,26.0000,7.4500,26.0000,26.0000,7.4500,26.0000,55.0000,11.2000,22.0000,55.0000,11.2000  # 1-4 
22.0000,26.0000,7.6500,26.0000,26.0000,7.6500,26.0000,55.0000,11.4000,22.0000,55.0000,11.4000  # 5-8 
*visp,8,6,0.00,1_ramp_up concrete_slab  # visual   4 coords follow:
22.0000,26.0000,11.2500,26.0000,26.0000,11.2500,26.0000,55.0000,15.0000,22.0000,55.0000,15.0000  # 1-4 
22.0000,26.0000,11.4500,26.0000,26.0000,11.4500,26.0000,55.0000,15.2000,22.0000,55.0000,15.2000  # 5-8 
*visp,8,6,0.00,2_ramp_up concrete_slab  # visual   5 coords follow:
22.0000,26.0000,15.0500,26.0000,26.0000,15.0500,26.0000,55.0000,18.8000,22.0000,55.0000,18.8000  # 1-4 
22.0000,26.0000,15.2500,26.0000,26.0000,15.2500,26.0000,55.0000,19.0000,22.0000,55.0000,19.0000  # 5-8 
*visp,8,6,0.00,3_ramp_up concrete_slab  # visual   6 coords follow:
22.0000,26.0000,18.8500,26.0000,26.0000,18.8500,26.0000,55.0000,22.6000,22.0000,55.0000,22.6000  # 1-4 
22.0000,26.0000,19.0500,26.0000,26.0000,19.0500,26.0000,55.0000,22.8000,22.0000,55.0000,22.8000  # 5-8 
*visp,8,6,0.00,4_ramp_up concrete_slab  # visual   7 coords follow:
22.0000,26.0000,22.6500,26.0000,26.0000,22.6500,26.0000,55.0000,26.4000,22.0000,55.0000,26.4000  # 1-4 
22.0000,26.0000,22.8500,26.0000,26.0000,22.8500,26.0000,55.0000,26.6000,22.0000,55.0000,26.6000  # 5-8 
*visp,8,6,0.00,5_ramp_up concrete_slab  # visual   8 coords follow:
22.0000,26.0000,26.4500,26.0000,26.0000,26.4500,26.0000,55.0000,30.2000,22.0000,55.0000,30.2000  # 1-4 
22.0000,26.0000,26.6500,26.0000,26.0000,26.6500,26.0000,55.0000,30.4000,22.0000,55.0000,30.4000  # 5-8 
*visp,8,6,0.00,b2_ramp_dn concrete_slab  # visual   9 coords follow:
27.0000,26.0000,3.7000,31.5000,26.0000,3.7000,31.5000,55.0000,-0.1500,27.0000,55.0000,-0.1500  # 1-4 
27.0000,26.0000,3.9000,31.5000,26.0000,3.9000,31.5000,55.0000,0.0500,27.0000,55.0000,0.0500  # 5-8 
*visp,8,6,0.00,b1_ramp_dn concrete_slab  # visual  10 coords follow:
27.0000,26.0000,7.5000,31.5000,26.0000,7.5000,31.5000,55.0000,3.6500,27.0000,55.0000,3.6500  # 1-4 
27.0000,26.0000,7.7000,31.5000,26.0000,7.7000,31.5000,55.0000,3.8500,27.0000,55.0000,3.8500  # 5-8 
*visp,8,6,0.00,g_ramp_dn concrete_slab  # visual  11 coords follow:
27.0000,26.0000,11.3000,31.5000,26.0000,11.3000,31.5000,55.0000,7.4500,27.0000,55.0000,7.4500  # 1-4 
27.0000,26.0000,11.5000,31.5000,26.0000,11.5000,31.5000,55.0000,7.6500,27.0000,55.0000,7.6500  # 5-8 
*visp,8,6,0.00,1_ramp_dn concrete_slab  # visual  12 coords follow:
27.0000,26.0000,15.1000,31.5000,26.0000,15.1000,31.5000,55.0000,11.2500,27.0000,55.0000,11.2500  # 1-4 
27.0000,26.0000,15.3000,31.5000,26.0000,15.3000,31.5000,55.0000,11.4500,27.0000,55.0000,11.4500  # 5-8 
*visp,8,6,0.00,2_ramp_dn concrete_slab  # visual  13 coords follow:
27.0000,26.0000,18.9000,31.5000,26.0000,18.9000,31.5000,55.0000,15.0500,27.0000,55.0000,15.0500  # 1-4 
27.0000,26.0000,19.1000,31.5000,26.0000,19.1000,31.5000,55.0000,15.2500,27.0000,55.0000,15.2500  # 5-8 
*visp,8,6,0.00,3_ramp_dn concrete_slab  # visual  14 coords follow:
27.0000,26.0000,22.7000,31.5000,26.0000,22.7000,31.5000,55.0000,18.8500,27.0000,55.0000,18.8500  # 1-4 
27.0000,26.0000,22.9000,31.5000,26.0000,22.9000,31.5000,55.0000,19.0500,27.0000,55.0000,19.0500  # 5-8 
*visp,8,6,0.00,4_ramp_dn concrete_slab  # visual  15 coords follow:
27.0000,26.0000,26.5000,31.5000,26.0000,26.5000,31.5000,55.0000,22.6500,27.0000,55.0000,22.6500  # 1-4 
27.0000,26.0000,26.7000,31.5000,26.0000,26.7000,31.5000,55.0000,22.8500,27.0000,55.0000,22.8500  # 5-8 
*visp,8,6,0.00,5_ramp_dn concrete_slab  # visual  16 coords follow:
27.0000,26.0000,30.3000,31.5000,26.0000,30.3000,31.5000,55.0000,26.4500,27.0000,55.0000,26.4500  # 1-4 
27.0000,26.0000,30.5000,31.5000,26.0000,30.5000,31.5000,55.0000,26.6500,27.0000,55.0000,26.6500  # 5-8 
*end_visual
