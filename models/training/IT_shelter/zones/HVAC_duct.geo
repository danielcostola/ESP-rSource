*Geometry 1.1,GEN,HVAC_duct                     #  tag file-version, file-format, zone-name
*date Tue Sep 17 12:07:51 2024
HVAC_duct describes ductwork for ext supply air
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.45000  7.20000  1.00000
*vertex  0.15000  7.20000  1.00000
*vertex  0.15000  7.20000  1.40000
*vertex  0.45000  7.20000  1.40000
*vertex  2.80000  7.20000  1.00000              #   5
*vertex  2.50000  7.20000  1.00000
*vertex  2.50000  7.20000  1.40000
*vertex  2.80000  7.20000  1.40000
*vertex  0.45000  7.40000  1.00000
*vertex  0.15000  7.70000  1.00000              #  10
*vertex  0.15000  7.70000  1.40000
*vertex  0.45000  7.40000  1.40000
*vertex  2.50000  7.40000  1.00000
*vertex  2.80000  7.70000  1.00000
*vertex  2.80000  7.70000  1.40000              #  15
*vertex  2.50000  7.40000  1.40000
*vertex  1.00000  7.40000  1.00000
*vertex  1.00000  7.40000  1.40000
*vertex  2.00000  7.40000  1.00000
*vertex  1.00000  7.70000  1.00000              #  20
*vertex  2.00000  7.70000  1.00000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,4,3
*edges,4,6,5,8,7
*edges,8,3,4,12,16,7,8,15,11
*edges,4,13,6,7,16
*edges,7,9,17,19,13,16,18,12                    #   5
*edges,4,1,9,12,4
*edges,4,10,2,3,11
*edges,6,14,21,20,10,11,15
*edges,4,5,14,15,8
*edges,6,1,2,10,20,17,9                         #  10
*edges,4,19,17,20,21
*edges,6,5,6,13,19,21,14
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf inlet_grill  ,VERT    ,-            ,GRILL    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      002    012  #   1 to inlet_grill:Left_Isle
*surf inlet_grill  ,VERT    ,-            ,GRILL    ,-        ,steel_gr_3mm             ,OPAQUE           ,ANOTHER      004    017  #   2 to inlet_grill:PSU_Zone
*surf duct_top     ,CEIL    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf side_a       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf side_b       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf side_c       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   6 external
*surf side_d       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf side_f       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf side_g       ,VERT    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #   9 external
*surf base_a       ,FLOR    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #  10 external
*surf to_hvac      ,FLOR    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      012    001  #  11 to to_hvac:hvac
*surf base_b       ,FLOR    ,-            ,-        ,-        ,tank_i_35mmi             ,OPAQUE           ,EXTERIOR     000    000  #  12 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 0 4.00 0                             # zone base
