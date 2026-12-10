*Geometry 1.1,GEN,Equipment                     #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:05 2024
Equipment describes a for telecom equipment
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.60000  2.40000  0.00000
*vertex  1.40000  2.40000  0.00000
*vertex  1.40000  7.20000  0.00000
*vertex  0.60000  7.20000  0.00000
*vertex  0.60000  2.40000  2.00000              #   5
*vertex  1.40000  2.40000  2.00000
*vertex  1.40000  7.20000  2.00000
*vertex  0.60000  7.20000  2.00000
*vertex  0.60000  3.20000  0.00000
*vertex  1.40000  3.20000  0.00000              #  10
*vertex  0.60000  3.20000  2.00000
*vertex  1.40000  3.20000  2.00000
*vertex  0.60000  4.00000  0.00000
*vertex  1.40000  4.00000  0.00000
*vertex  0.60000  4.00000  2.00000              #  15
*vertex  1.40000  4.00000  2.00000
*vertex  0.60000  4.80000  0.00000
*vertex  1.40000  4.80000  0.00000
*vertex  0.60000  4.80000  2.00000
*vertex  1.40000  4.80000  2.00000              #  20
*vertex  0.60000  5.60000  0.00000
*vertex  1.40000  5.60000  0.00000
*vertex  0.60000  5.60000  2.00000
*vertex  1.40000  5.60000  2.00000
*vertex  0.60000  6.40000  0.00000              #  25
*vertex  1.40000  6.40000  0.00000
*vertex  0.60000  6.40000  2.00000
*vertex  1.40000  6.40000  2.00000
*vertex  1.40000  6.50000  0.10000
*vertex  1.40000  7.10000  0.10000              #  30
*vertex  1.40000  7.10000  1.90000
*vertex  1.40000  6.50000  1.90000
*vertex  1.40000  5.70000  0.10000
*vertex  1.40000  6.30000  0.10000
*vertex  1.40000  6.30000  1.90000              #  35
*vertex  1.40000  5.70000  1.90000
*vertex  1.40000  4.90000  0.10000
*vertex  1.40000  5.50000  0.10000
*vertex  1.40000  5.50000  1.90000
*vertex  1.40000  4.90000  1.90000              #  40
*vertex  1.40000  4.10000  0.10000
*vertex  1.40000  4.70000  0.10000
*vertex  1.40000  4.70000  1.90000
*vertex  1.40000  4.10000  1.90000
*vertex  1.40000  3.30000  0.10000              #  45
*vertex  1.40000  3.90000  0.10000
*vertex  1.40000  3.90000  1.90000
*vertex  1.40000  3.30000  1.90000
*vertex  0.65000  3.20000  0.05000
*vertex  1.35000  3.20000  0.05000              #  50
*vertex  1.35000  3.20000  1.95000
*vertex  0.65000  3.20000  1.95000
*vertex  0.65000  4.00000  0.05000
*vertex  1.35000  4.00000  0.05000
*vertex  1.35000  4.00000  1.95000              #  55
*vertex  0.65000  4.00000  1.95000
*vertex  0.65000  4.80000  0.05000
*vertex  1.35000  4.80000  0.05000
*vertex  1.35000  4.80000  1.95000
*vertex  0.65000  4.80000  1.95000              #  60
*vertex  0.65000  5.60000  0.05000
*vertex  1.35000  5.60000  0.05000
*vertex  1.35000  5.60000  1.95000
*vertex  0.65000  5.60000  1.95000
*vertex  0.65000  6.40000  0.05000              #  65
*vertex  1.35000  6.40000  0.05000
*vertex  1.35000  6.40000  1.95000
*vertex  0.65000  6.40000  1.95000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,10,12,6
*edges,4,3,4,8,7
*edges,4,4,25,27,8
*edges,14,5,6,12,16,20,24,28,7,8,27,23,19,15,11  #   5
*edges,14,1,9,13,17,21,25,4,3,26,22,18,14,10,2
*edges,4,25,21,23,27
*edges,4,21,17,19,23
*edges,4,17,13,15,19
*edges,4,13,9,11,15                             #  10
*edges,4,9,1,5,11
*edges,10,26,29,32,31,30,29,26,3,7,28
*edges,10,22,33,36,35,34,33,22,26,28,24
*edges,10,18,37,40,39,38,37,18,22,24,20
*edges,10,14,41,44,43,42,41,14,18,20,16         #  15
*edges,10,10,45,48,47,46,45,10,14,16,12
*edges,4,29,30,31,32
*edges,4,33,34,35,36
*edges,4,37,38,39,40
*edges,4,41,42,43,44                            #  20
*edges,4,45,46,47,48
*edges,4,49,50,51,52
*edges,4,50,49,52,51
*edges,4,53,54,55,56
*edges,4,54,53,56,55                            #  25
*edges,4,57,58,59,60
*edges,4,58,57,60,59
*edges,4,61,62,63,64
*edges,4,62,61,64,63
*edges,4,65,66,67,68                            #  30
*edges,4,66,65,68,67
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf equip_end    ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      001    005  #   1 to Equip_wall:Entry_Area
*surf eq_fr_f      ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    016  #   2 to eq_fr_f:Right_Isle
*surf Rear_wall    ,VERT    ,-            ,-        ,-        ,insul_frc_facade         ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf eq_bk_a      ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      002    006  #   4 to eq_bk_a:Left_Isle
*surf rack_top     ,CEIL    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      008    006  #   5 to Base-6:Above_Equip
*surf rack_base    ,FLOR    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,GROUND       001    000  #   6 ground profile  1
*surf eq_bk_b      ,VERT    ,-            ,WINDOW   ,AJAR-BID ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      002    007  #   7 to eq_bk_b:Left_Isle
*surf eq_bk_c      ,VERT    ,-            ,-        ,-        ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      002    008  #   8 to eq_bk_c:Left_Isle
*surf eq_bk_d      ,VERT    ,-            ,WINDOW   ,AJAR-BID ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      002    009  #   9 to eq_bk_d:Left_Isle
*surf eq_bk_e      ,VERT    ,-            ,-        ,-        ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      002    010  #  10 to eq_bk_e:Left_Isle
*surf eq_bk_f      ,VERT    ,-            ,-        ,-        ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      002    011  #  11 to eq_bk_f:Left_Isle
*surf eq_fr_a      ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    017  #  12 to eq_fr_a:Right_Isle
*surf eq_fr_b      ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    018  #  13 to eq_fr_b:Right_Isle
*surf eq_fr_c      ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    019  #  14 to eq_fr_c:Right_Isle
*surf eq_fr_d      ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    020  #  15 to eq_fr_d:Right_Isle
*surf eq_fr_e      ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    021  #  16 to eq_fr_e:Right_Isle
*surf eq_fr_agr    ,VERT    ,eq_fr_a      ,C-WINDOW ,CRACK    ,single_glaz              ,SCF8783_06nb     ,ANOTHER      005    022  #  17 to eq_fr_agr:Right_Isle
*surf eq_fr_bgr    ,VERT    ,eq_fr_b      ,C-WINDOW ,AJAR-BID ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      005    023  #  18 to eq_fr_bgr:Right_Isle
*surf eq_fr_cgr    ,VERT    ,eq_fr_c      ,C-WINDOW ,CRACK    ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      005    024  #  19 to eq_fr_cgr:Right_Isle
*surf eq_fr_dgr    ,VERT    ,eq_fr_d      ,C-WINDOW ,AJAR-BID ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      005    025  #  20 to eq_fr_dgr:Right_Isle
*surf eq_fr_egr    ,VERT    ,eq_fr_e      ,C-WINDOW ,CRACK    ,single_glaz              ,SCF8783_06nb     ,ANOTHER      005    026  #  21 to eq_fr_egr:Right_Isle
*surf eq_bulkh_f   ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    023  #  22 to eq_bulkh_f_:Equipment
*surf eq_bulkh_f_  ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    022  #  23 to eq_bulkh_f:Equipment
*surf eq_bulkh_e   ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    025  #  24 to eq_bulkh_e_:Equipment
*surf eq_bulkh_e_  ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    024  #  25 to eq_bulkh_e:Equipment
*surf eq_bulkh_d   ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    027  #  26 to eq_bulkh_d_:Equipment
*surf eq_bulkh_d_  ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    026  #  27 to eq_bulkh_d:Equipment
*surf eq_bulkh_c   ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    029  #  28 to eq_bulkh_c_:Equipment
*surf eq_bulkh_c_  ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    028  #  29 to eq_bulkh_c:Equipment
*surf eq_bulkh_b   ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    031  #  30 to eq_bulkh_b_:Equipment
*surf eq_bulkh_b_  ,VERT    ,-            ,PARTN    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    030  #  31 to eq_bulkh_b:Equipment
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     3.84 0                      # zone base list
# 
# visual entities: *vis = visual blocks  *vis3 = visual 3 axis  *visp = visual polys  *vobject = named collection
*visual_start
*vis,0.7000,2.5000,0.1000,0.4800,0.4500,0.0500,0.00,1.00,eq_f_box_a collector_pl  # visual   1
*vis,0.7000,2.5000,0.2000,0.4800,0.4500,0.0500,0.00,1.00,eq_f_box_b collector_pl  # visual   2
*vis,0.7000,2.5000,0.3000,0.4800,0.4500,0.0500,0.00,1.00,eq_f_box_c collector_pl  # visual   3
*vis,0.7000,3.3000,0.6000,0.4800,0.4500,0.0500,0.00,1.00,eq_e_box_a collector_pl  # visual   4
*vis,0.7000,3.3000,0.7000,0.4800,0.4500,0.0500,0.00,1.00,eq_e_box_b collector_pl  # visual   5
*vis,0.7000,4.1000,0.8000,0.4800,0.4500,0.0500,0.00,1.00,eq_d_box_c collector_pl  # visual   6
*vis,0.7000,3.3000,0.8000,0.4800,0.4500,0.0500,0.00,1.00,eq_e_box_c collector_pl  # visual   7
*vis,0.7000,3.3000,0.9000,0.4800,0.4500,0.0500,0.00,1.00,eq_e_box_d collector_pl  # visual   8
*vis,0.7000,4.1000,0.9000,0.4800,0.4500,0.0500,0.00,1.00,eq_d_box_d collector_pl  # visual   9
*vis,0.7000,4.1000,1.1000,0.4800,0.4500,0.0500,0.00,1.00,eq_d_box_e collector_pl  # visual  10
*vis,0.7000,4.1000,1.3000,0.4800,0.4500,0.0500,0.00,1.00,eq_d_box_f collector_pl  # visual  11
*vis,0.7000,4.9000,0.6000,0.4800,0.4500,0.0500,0.00,1.00,eq_c_box_a collector_pl  # visual  12
*vis,0.7000,4.9000,0.8000,0.4800,0.4500,0.0500,0.00,1.00,eq_c_box_b collector_pl  # visual  13
*vis,0.7000,4.9000,1.0000,0.4800,0.4500,0.0500,0.00,1.00,eq_c_box_c collector_pl  # visual  14
*vis,0.7000,4.9000,1.2000,0.4800,0.4500,0.0500,0.00,1.00,eq_c_box_d collector_pl  # visual  15
*vis,0.7000,4.9000,1.4000,0.4800,0.4500,0.0500,0.00,1.00,eq_c_box_e collector_pl  # visual  16
*end_visual
