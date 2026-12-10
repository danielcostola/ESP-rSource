*Geometry 1.1,GEN,Left_Isle                     #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:00 2024
Left_Isle describes a  circulation zone
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  2.40000  0.00000
*vertex  0.60000  2.40000  0.00000
*vertex  0.60000  7.20000  0.00000
*vertex  0.00000  7.20000  0.00000
*vertex  0.00000  2.40000  2.00000              #   5
*vertex  0.60000  2.40000  2.00000
*vertex  0.60000  7.20000  2.00000
*vertex  0.00000  7.20000  2.00000
*vertex  0.60000  6.40000  0.00000
*vertex  0.60000  6.40000  2.00000              #  10
*vertex  0.60000  5.60000  0.00000
*vertex  0.60000  5.60000  2.00000
*vertex  0.60000  4.80000  0.00000
*vertex  0.60000  4.80000  2.00000
*vertex  0.60000  4.00000  0.00000              #  15
*vertex  0.60000  4.00000  2.00000
*vertex  0.60000  3.20000  0.00000
*vertex  0.60000  3.20000  2.00000
*vertex  0.45000  7.20000  1.00000
*vertex  0.15000  7.20000  1.00000              #  20
*vertex  0.15000  7.20000  1.40000
*vertex  0.45000  7.20000  1.40000
*vertex  0.20000  6.20000  2.00000
*vertex  0.50000  6.20000  2.00000
*vertex  0.50000  5.90000  2.00000              #  25
*vertex  0.20000  5.90000  2.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,10,3,4,8,21,20,19,22,21,8,7
*edges,4,4,1,5,8
*edges,15,5,6,18,16,14,12,25,26,23,24,25,12,10,7,8
*edges,9,1,4,3,9,11,13,15,17,2                  #   5
*edges,4,9,3,7,10
*edges,4,11,9,10,12
*edges,4,13,11,12,14
*edges,4,15,13,14,16
*edges,4,17,15,16,18                            #  10
*edges,4,2,17,18,6
*edges,4,19,20,21,22
*edges,4,24,23,26,25
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf fict_access  ,VERT    ,-            ,WINDOW   ,AJAR-BID ,fictitious               ,SC_fictit        ,ANOTHER      001    006  #   1 to LI_wall:Entry_Area
*surf Back_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf Left_wall    ,VERT    ,-            ,-        ,-        ,BSC_Ext_Wall             ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf Top-5        ,CEIL    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      007    006  #   4 to Base-6:Above_LI
*surf Floor        ,FLOR    ,-            ,-        ,-        ,BSC_open_floor           ,OPAQUE           ,GROUND       001    000  #   5 ground profile  1
*surf eq_bk_a      ,VERT    ,-            ,-        ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      003    004  #   6 to eq_bk_a:Equipment
*surf eq_bk_b      ,VERT    ,-            ,WINDOW   ,AJAR-BID ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      003    007  #   7 to eq_bk_b:Equipment
*surf eq_bk_c      ,VERT    ,-            ,-        ,-        ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      003    008  #   8 to eq_bk_c:Equipment
*surf eq_bk_d      ,VERT    ,-            ,WINDOW   ,AJAR-BID ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      003    009  #   9 to eq_bk_d:Equipment
*surf eq_bk_e      ,VERT    ,-            ,-        ,-        ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      003    010  #  10 to eq_bk_e:Equipment
*surf eq_bk_f      ,VERT    ,-            ,-        ,-        ,IT_rack_mesh             ,SAZ3348_10nb     ,ANOTHER      003    011  #  11 to eq_bk_f:Equipment
*surf inlet_grill  ,VERT    ,Back_wall    ,GRILL    ,INLET    ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      011    001  #  12 to inlet_grill:HVAC_duct
*surf open_LI      ,CEIL    ,Top-5        ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      007    007  #  13 to open_LI:Above_LI
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     4.48 0                      # zone base list
