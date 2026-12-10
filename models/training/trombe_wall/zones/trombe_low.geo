*Geometry 1.1,GEN,trombe_low                    #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:56:59 2024
trombe_low describes lower section of trombe air gap
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  1.00000  0.00000
*vertex  4.00000  1.00000  0.00000
*vertex  4.00000  1.20000  0.00000
*vertex  0.00000  1.20000  0.00000
*vertex  0.00000  1.00000  0.75000              #   5
*vertex  4.00000  1.00000  0.75000
*vertex  4.00000  1.20000  0.75000
*vertex  0.00000  1.20000  0.75000
*vertex  2.00000  1.00000  0.00000
*vertex  2.20000  1.00000  0.00000              #  10
*vertex  2.20000  1.00000  0.20000
*vertex  2.00000  1.00000  0.20000
*vertex  1.00000  1.20000  0.00000
*vertex  0.80000  1.20000  0.00000
*vertex  0.80000  1.20000  0.20000              #  15
*vertex  1.00000  1.20000  0.20000
# 
# tag, number of vertices followed by list of associated vert
*edges,8,1,9,12,11,10,2,6,5
*edges,4,2,3,7,6
*edges,8,3,13,16,15,14,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,8,1,4,14,13,3,2,10,9
*edges,4,9,10,11,12
*edges,4,13,14,15,16
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf front        ,VERT    ,-            ,C-WINDOW ,CRACK    ,single_glz               ,SCF8477_10nb     ,EXTERIOR     000    000  #   1 external
*surf right        ,VERT    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf trombe_face  ,VERT    ,-            ,-        ,-        ,trombe_mas_a             ,OPAQUE           ,ANOTHER      006    001  #   3 to wall_tlow:office
*surf fict_left    ,VERT    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      005    006  #   4 to fict_low:bypass
*surf fict_up      ,CEIL    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      002    006  #   5 to fict_base:trombe_mid
*surf base         ,FLOR    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,GROUND       001    000  #   6 ground profile  1
*surf out_vent     ,VERT    ,front        ,GRILL    ,OPEN     ,int_doors                ,OPAQUE           ,EXTERIOR     000    000  #   7 external
*surf low_in_vent  ,VERT    ,trombe_face  ,GRILL    ,OPEN     ,int_doors                ,OPAQUE           ,ANOTHER      006    010  #   8 to low_in_vent:office
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable   2                   # list of surfs
1 7
# 
*insol_calc all_applicable   1                  # insolation sources
1
# 
*base_list 1 6,     0.80 0                      # zone base list
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20                             # geometric blocks
*obs,0.0000,0.0000,3.0000,4.0000,1.0000,0.1000,0.00,1.00,overhang extern_wall  # block   1
*end_block
