*Geometry 1.1,GEN,basement                      #  tag file-version, file-format, zone-name
*date Wed Jan 15 03:34:04 2025
basement describes the basement not including the area below the
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   0.00000   0.00000   0.00000
*vertex  12.00000   0.00000   0.00000
*vertex  12.00000   6.79000   0.00000
*vertex   4.97000   6.79000   0.00000
*vertex   4.97000  12.20000   0.00000           #   5
*vertex   0.00000  12.20000   0.00000
*vertex   0.00000   0.00000   2.60000
*vertex  12.00000   0.00000   2.60000
*vertex  12.00000   6.79000   2.60000
*vertex   4.97000   6.79000   2.60000           #  10
*vertex   4.97000  12.20000   2.60000
*vertex   0.00000  12.20000   2.60000
*vertex   4.83000   0.00000   2.60000
*vertex   4.83000   2.27000   0.00000
*vertex   4.83000   2.27000   2.60000           #  15
*vertex   7.25000   2.27000   2.60000
*vertex   7.25000   0.00000   2.60000
*vertex   4.83000   0.00000   0.00000
*vertex   7.25000   0.00000   0.00000
*vertex   7.25000   2.27000   0.00000           #  20
# 
# tag, number of vertices followed by list of associated vert
*edges,4,3,4,10,9
*edges,4,4,5,11,10
*edges,4,5,6,12,11
*edges,10,7,13,15,16,17,8,9,10,11,12
*edges,10,1,6,5,4,3,2,19,20,14,18               #   5
*edges,4,13,18,14,15
*edges,4,16,15,14,20
*edges,4,17,16,20,19
*edges,4,19,2,8,17
*edges,4,1,18,13,7                              #  10
*edges,4,2,3,9,8
*edges,4,6,1,7,12
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf found_lft2   ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,GROUND       001    000  #   1 ground profile  1
*surf found_frnt2  ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,GROUND       001    000  #   2 ground profile  1
*surf found_lft1   ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,GROUND       001    000  #   3 ground profile  1
*surf bsment_ceiln ,CEIL    ,-            ,-        ,-        ,floors_r                 ,OPAQUE           ,ANOTHER      003    019  #   4 to main_floor:mainfloor
*surf bsment_floor ,FLOR    ,-            ,-        ,-        ,slab_floor               ,OPAQUE           ,GROUND       001    000  #   5 ground profile  1
*surf stair_north  ,VERT    ,-            ,-        ,-        ,int_partitn              ,OPAQUE           ,ANOTHER      005    004  #   6 to bsm_north:stairwell
*surf stair_east   ,VERT    ,-            ,-        ,-        ,fictitious               ,SC_fictit        ,ANOTHER      005    003  #   7 to bsm_east:stairwell
*surf stair_south  ,VERT    ,-            ,-        ,-        ,int_partitn              ,OPAQUE           ,ANOTHER      005    002  #   8 to bsm_south:stairwell
*surf found_rgt2   ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,GROUND       001    000  #   9 ground profile  1
*surf found_rgt1   ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,GROUND       001    000  #  10 ground profile  1
*surf found_frnt1  ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,GROUND       001    000  #  11 ground profile  1
*surf found_back   ,VERT    ,-            ,-        ,-        ,foundation_              ,OPAQUE           ,GROUND       001    000  #  12 ground profile  1
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 5,   102.87 0                      # zone base list
