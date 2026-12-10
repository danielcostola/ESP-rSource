*Geometry 1.1,GEN,Entry_Area                    #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:06:54 2024
Entry_Area describes circulation area inside the door.
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  0.00000  0.00000
*vertex  3.00000  0.00000  0.00000
*vertex  3.00000  2.40000  0.00000
*vertex  2.40000  2.40000  0.00000
*vertex  1.40000  2.40000  0.00000              #   5
*vertex  0.60000  2.40000  0.00000
*vertex  0.00000  2.40000  0.00000
*vertex  0.00000  0.00000  2.00000
*vertex  3.00000  0.00000  2.00000
*vertex  3.00000  2.40000  2.00000              #  10
*vertex  2.40000  2.40000  2.00000
*vertex  1.40000  2.40000  2.00000
*vertex  0.60000  2.40000  2.00000
*vertex  0.00000  2.40000  2.00000
*vertex  1.10000  0.00000  0.00000              #  15
*vertex  1.90000  0.00000  0.00000
*vertex  1.90000  0.00000  2.00000
*vertex  1.10000  0.00000  2.00000
*vertex  2.30500  0.10500  0.69500
*vertex  2.89500  0.10500  0.69500              #  20
*vertex  2.89500  2.09500  0.69500
*vertex  2.30500  2.09500  0.69500
*vertex  1.79293  1.03435  0.50500
*vertex  2.12527  1.36669  0.50500
*vertex  1.81414  1.67782  0.50500              #  25
*vertex  1.48180  1.34548  0.50500
*vertex  1.47473  1.35255  0.56500
*vertex  1.80707  1.68489  0.56500
*vertex  1.77242  1.71954  1.05500
*vertex  1.44008  1.38720  1.05500              #  30
*vertex  1.30000  1.20000  2.00000
*vertex  1.70000  1.20000  2.00000
*vertex  1.70000  0.80000  2.00000
*vertex  1.30000  0.80000  2.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,15,18,17,16,2,9,17,18,8
*edges,4,2,3,10,9
*edges,4,3,4,11,10
*edges,4,4,5,12,11
*edges,4,5,6,13,12                              #   5
*edges,4,6,7,14,13
*edges,4,7,1,8,14
*edges,15,8,18,34,31,32,33,34,18,17,9,10,11,12,13,14
*edges,9,1,7,6,5,4,3,2,16,15
*edges,4,15,16,17,18                            #  10
*edges,4,19,20,21,22
*edges,4,20,19,22,21
*edges,4,23,24,25,26
*edges,4,24,23,26,25
*edges,4,27,28,29,30                            #  15
*edges,4,28,27,30,29
*edges,4,32,31,34,33
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Front_wall   ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf Right_wall   ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf PSU_wall     ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      004    001  #   3 to psu_at_entry:PSU_Zone
*surf RI_wall      ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      005    001  #   4 to Entry_wall:Right_Isle
*surf Equip_wall   ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    001  #   5 to equip_end:Equipment
*surf LI_wall      ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      002    001  #   6 to fict_access:Left_Isle
*surf Left_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf Top-8        ,CEIL    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      006    009  #   8 to fict_horiz:Above_Entry
*surf Floor        ,FLOR    ,-            ,-        ,-        ,BSC_open_floor           ,OPAQUE           ,GROUND       001    000  #   9 ground profile  1
*surf Ext_Door     ,VERT    ,Front_wall   ,DOOR     ,UNDERCUT ,BSC_Door                 ,OPAQUE           ,EXTERIOR     000    000  #  10 external
*surf adesk_t      ,CEIL    ,-            ,FURNI    ,-        ,door                     ,OPAQUE           ,ANOTHER      001    012  #  11 to adesk_t_:Entry_Area
*surf adesk_t_     ,FLOR    ,-            ,FURNI    ,-        ,door                     ,OPAQUE           ,ANOTHER      001    011  #  12 to adesk_t:Entry_Area
*surf aseat        ,CEIL    ,-            ,FURNI    ,-        ,upholstery               ,OPAQUE           ,ANOTHER      001    014  #  13 to aseat_:Entry_Area
*surf aseat_       ,FLOR    ,-            ,FURNI    ,-        ,upholstery               ,OPAQUE           ,ANOTHER      001    013  #  14 to aseat:Entry_Area
*surf astback      ,SLOP    ,-            ,FURNI    ,-        ,upholstery               ,OPAQUE           ,ANOTHER      001    016  #  15 to astback_:Entry_Area
*surf astback_     ,SLOP    ,-            ,FURNI    ,-        ,upholstery               ,OPAQUE           ,ANOTHER      001    015  #  16 to astback:Entry_Area
*surf opening      ,CEIL    ,Top-8        ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      006    011  #  17 to opening:Above_Entry
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 9,     7.20 0                      # zone base list
# 
# visual entities: *vis = visual blocks  *vis3 = visual 3 axis  *visp = visual polys  *vobject = named collection
*visual_start
*vis,2.3000,0.1000,0.6900,0.6000,2.0000,0.0250,0.00,1.00,adesk_top door  # visual   1
*vis,2.4000,0.2000,0.0000,0.0500,0.0500,0.6900,0.00,1.00,adesk_leg_a steel_pl_3mm  # visual   2
*vis,2.8000,0.2000,0.0000,0.0500,0.0500,0.6900,0.00,1.00,adesk_leg_b steel_pl_3mm  # visual   3
*vis,2.4000,2.0000,0.0000,0.0500,0.0500,0.6900,0.00,1.00,adesk_leg_c steel_pl_3mm  # visual   4
*vis,2.8000,2.0000,0.0000,0.0500,0.0500,0.6900,0.00,1.00,adesk_leg_d steel_pl_3mm  # visual   5
*vis,1.7929,1.0273,0.5000,0.4800,0.4500,0.0600,45.00,1.00,aseat upholstery  # visual   6
*vis,1.7081,1.0131,0.7200,0.0900,0.2300,0.0250,45.00,1.00,ar_arm upholstery  # visual   7
*vis,2.1041,1.4091,0.7200,0.0900,0.2300,0.0250,45.00,1.00,al_arm upholstery  # visual   8
*visp,8,6,0.00,aseat_bk upholstery  # visual   9 coords follow:
1.4747,1.3455,0.5600,1.8141,1.6849,0.5600,1.7859,1.7132,0.5600,1.4464,1.3738,0.5600  # 1-4 
1.4380,1.3794,1.0600,1.7774,1.7188,1.0600,1.7491,1.7471,1.0600,1.4097,1.4077,1.0600  # 5-8 
*vis,1.5702,1.1298,0.0800,0.6500,0.0300,0.0500,45.00,1.00,across_a steel_gr_3mm  # visual  10
*vis,2.0298,1.1298,0.0800,0.6500,0.0300,0.0500,135.00,1.00,across_b steel_gr_3mm  # visual  11
*vis,1.8000,1.3313,0.1000,0.0800,0.0800,0.4000,45.00,1.00,apost PH_alu_frame  # visual  12
*vis,1.6656,1.1546,0.5000,0.0250,0.0500,0.2300,45.00,1.00,ar_arm_rest steel_gr_3mm  # visual  13
*vis,2.0051,1.4940,0.5000,0.0250,0.0500,0.2300,45.00,1.00,al_arm_rest steel_gr_3mm  # visual  14
*vis,1.5702,1.1298,0.0000,0.0600,0.0300,0.0600,45.00,1.00,aroll_a sensor_case  # visual  15
*vis,1.9980,1.5576,0.0000,0.0600,0.0300,0.0600,45.00,1.00,aroll_b sensor_case  # visual  16
*vis,2.0298,1.1298,0.0000,0.0300,0.0600,0.0600,135.00,1.00,aroll_c sensor_case  # visual  17
*vis,1.5737,1.5859,0.0000,0.0300,0.0600,0.0600,135.00,1.00,aroll_d sensor_case  # visual  18
*vobject,aoffice-dsk2,office desk 0.6mx2.0m, 5,adesk_top,adesk_leg_a,adesk_leg_b,adesk_leg_c,adesk_leg_d
*vobject,aswiv-chair,standard office chair,13,aseat,ar_arm,al_arm,aseat_bk,across_a,across_b,apost,ar_arm_rest,al_arm_rest,aroll_a,aroll_b,aroll_c,aroll_d
*end_visual
