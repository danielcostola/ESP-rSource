*Geometry 1.1,GEN,trombe_mid2                   #  tag file-version, file-format, zone-name
*date Wed Sep 18 08:57:10 2024
trombe_mid2 describes upper middle section of trombe wall gap
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  1.00000  1.50000
*vertex  4.00000  1.00000  1.50000
*vertex  4.00000  1.20000  1.50000
*vertex  0.00000  1.20000  1.50000
*vertex  0.00000  1.00000  2.25000              #   5
*vertex  4.00000  1.00000  2.25000
*vertex  4.00000  1.20000  2.25000
*vertex  0.00000  1.20000  2.25000
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5
*edges,4,2,3,7,6
*edges,4,3,4,8,7
*edges,4,4,1,5,8
*edges,4,5,6,7,8                                #   5
*edges,4,1,4,3,2
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf front        ,VERT    ,-            ,-        ,-        ,single_glz               ,SCF8477_10nb     ,EXTERIOR     000    000  #   1 external
*surf right        ,VERT    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,SIMILAR      000    000  #   2 identical environment
*surf trombe_face  ,VERT    ,-            ,-        ,-        ,trombe_mas_a             ,OPAQUE           ,ANOTHER      006    008  #   3 to wall_tup:office
*surf fict_left    ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      005    008  #   4 to fict_mid2:bypass
*surf fict_up      ,CEIL    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      004    006  #   5 to fict_base:trombe_up
*surf fict_base    ,FLOR    ,-            ,GRILL    ,OPEN     ,fictitious               ,SC_fictit        ,ANOTHER      002    005  #   6 to fict_up:trombe_mid
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable   1                   # list of surfs
1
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
