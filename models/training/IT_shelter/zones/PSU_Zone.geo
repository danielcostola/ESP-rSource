*Geometry 1.1,GEN,PSU_Zone                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:10 2024
PSU_Zone describes the power supply unit location
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  2.40000  2.40000  0.00000
*vertex  3.00000  2.40000  0.00000
*vertex  3.00000  7.20000  0.00000
*vertex  2.40000  7.20000  0.00000
*vertex  2.40000  2.40000  2.00000              #   5
*vertex  3.00000  2.40000  2.00000
*vertex  3.00000  7.20000  2.00000
*vertex  2.40000  7.20000  2.00000
*vertex  2.40000  3.20000  0.00000
*vertex  2.40000  3.20000  2.00000              #  10
*vertex  2.40000  4.00000  0.00000
*vertex  2.40000  4.00000  2.00000
*vertex  2.40000  4.80000  0.00000
*vertex  2.40000  4.80000  2.00000
*vertex  2.40000  5.60000  0.00000              #  15
*vertex  2.40000  5.60000  2.00000
*vertex  2.40000  6.40000  0.00000
*vertex  2.40000  6.40000  2.00000
*vertex  2.40000  7.00000  0.20000
*vertex  2.40000  6.60000  0.20000              #  20
*vertex  2.40000  6.60000  1.80000
*vertex  2.40000  7.00000  1.80000
*vertex  2.40000  6.30000  0.10000
*vertex  2.40000  5.70000  0.10000
*vertex  2.40000  5.70000  1.90000              #  25
*vertex  2.40000  6.30000  1.90000
*vertex  2.40000  5.40000  0.20000
*vertex  2.40000  5.00000  0.20000
*vertex  2.40000  5.00000  1.80000
*vertex  2.40000  5.40000  1.80000              #  30
*vertex  2.40000  4.70000  0.10000
*vertex  2.40000  4.10000  0.10000
*vertex  2.40000  4.10000  1.90000
*vertex  2.40000  4.70000  1.90000
*vertex  2.40000  3.10000  0.10000              #  35
*vertex  2.40000  2.50000  0.10000
*vertex  2.40000  2.50000  1.90000
*vertex  2.40000  3.10000  1.90000
*vertex  2.80000  7.20000  1.00000
*vertex  2.50000  7.20000  1.00000              #  40
*vertex  2.50000  7.20000  1.40000
*vertex  2.80000  7.20000  1.40000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,3,7,6
*edges,10,3,4,8,41,40,39,42,41,8,7
*edges,10,4,19,22,21,20,19,4,17,18,8
*edges,9,5,6,7,8,18,16,14,12,10                 #   5
*edges,9,1,9,11,13,15,17,4,3,2
*edges,10,17,23,26,25,24,23,17,15,16,18
*edges,10,15,27,30,29,28,27,15,13,14,16
*edges,10,13,31,34,33,32,31,13,11,12,14
*edges,4,11,9,10,12                             #  10
*edges,10,9,35,38,37,36,35,9,1,5,10
*edges,4,19,20,21,22
*edges,4,23,24,25,26
*edges,4,27,28,29,30
*edges,4,31,32,33,34                            #  15
*edges,4,35,36,37,38
*edges,4,39,40,41,42
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf psu_at_entry ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      001    003  #   1 to PSU_wall:Entry_Area
*surf Left_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf Rear_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf psu_fr_a     ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    005  #   4 to psu_fr_a:Right_Isle
*surf psu_upper    ,CEIL    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      010    006  #   5 to Base-6:Above_PSU
*surf Floor        ,FLOR    ,-            ,-        ,-        ,BSC_open_floor           ,OPAQUE           ,GROUND       001    000  #   6 ground profile  1
*surf psu_fr_b     ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    006  #   7 to psu_fr_b:Right_Isle
*surf psu_fr_c     ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    007  #   8 to psu_fr_c:Right_Isle
*surf psu_fr_d     ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    008  #   9 to psu_fr_d:Right_Isle
*surf psu_fr_e     ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    009  #  10 to psu_fr_e:Right_Isle
*surf psu_fr_f     ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      005    010  #  11 to psu_fr_f:Right_Isle
*surf psu_fr_agr   ,VERT    ,psu_fr_a     ,-        ,-        ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      005    011  #  12 to psu_fr_agr:Right_Isle
*surf psu_fr_bgr   ,VERT    ,psu_fr_b     ,C-WINDOW ,AJAR-BID ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      005    012  #  13 to psu_fr_bgr:Right_Isle
*surf psu_fr_cgr   ,VERT    ,psu_fr_c     ,-        ,-        ,single_glaz              ,SCF8783_06nb     ,ANOTHER      005    013  #  14 to psu_fr_cgr:Right_Isle
*surf psu_fr_dgr   ,VERT    ,psu_fr_d     ,C-WINDOW ,AJAR-BID ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      005    014  #  15 to psu_fr_dgr:Right_Isle
*surf psu_fr_fgr   ,VERT    ,psu_fr_f     ,C-WINDOW ,CRACK    ,single_glaz              ,SCF8783_06nb     ,ANOTHER      005    015  #  16 to psu_fr_fgr:Right_Isle
*surf inlet_grill  ,VERT    ,Rear_wall    ,GRILL    ,INLET    ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      011    002  #  17 to inlet_grill:HVAC_duct
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     2.88 0                      # zone base list
# 
# visual entities: *vis = visual blocks  *vis3 = visual 3 axis  *visp = visual polys  *vobject = named collection
*visual_start
*vis,2.5000,2.5000,0.4000,0.4500,0.5000,0.5000,0.00,1.00,bat_a steel_pl_3mm  # visual   1
*vis,2.5000,2.5000,1.0000,0.4500,0.5000,0.5000,0.00,1.00,bat_b steel_pl_3mm  # visual   2
*vis,2.5000,3.3000,0.4000,0.4500,0.5000,0.5000,0.00,1.00,bat_c steel_pl_3mm  # visual   3
*vis,2.5000,3.3000,1.0000,0.4500,0.5000,0.5000,0.00,1.00,bat_d steel_pl_3mm  # visual   4
*vis,2.5000,4.1000,0.2000,0.4500,0.5000,0.3000,0.00,1.00,ctl_a steel_pl_3mm  # visual   5
*vis,2.5000,4.9000,0.6000,0.4500,0.5000,0.3000,0.00,1.00,ctl_b steel_pl_3mm  # visual   6
*vis,2.5000,4.1000,0.6000,0.4500,0.5000,0.3000,0.00,1.00,ctl_c steel_pl_3mm  # visual   7
*vis,2.5000,4.9000,1.0000,0.4500,0.5000,0.3000,0.00,1.00,ctl_d steel_pl_3mm  # visual   8
*end_visual
