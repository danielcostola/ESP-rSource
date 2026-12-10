*Geometry 1.1,GEN,Zone_1                        #  tag file-version, file-format, zone-name
*date Mon Jan 20 15:33:43 2025
Zone_1 describes a single adiabatic zone
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  0.00000  0.00000  0.00000
*vertex  3.00000  0.00000  0.00000
*vertex  3.00000  4.00000  0.00000
*vertex  0.00000  4.00000  0.00000
*vertex  0.00000  0.00000  2.70000              #   5
*vertex  3.00000  0.00000  2.70000
*vertex  3.00000  4.00000  2.70000
*vertex  0.00000  4.00000  2.70000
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
*surf Surf-1       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ADIABATIC    000    000  #   1 adiabatic
*surf Surf-2       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ADIABATIC    000    000  #   2 adiabatic
*surf Surf-3       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ADIABATIC    000    000  #   3 adiabatic
*surf Surf-4       ,VERT    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ANOTHER      002    002  #   4 to Surf-2:Zone_2
*surf Surf-5       ,CEIL    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ADIABATIC    000    000  #   5 adiabatic
*surf Surf-6       ,FLOR    ,-            ,-        ,-        ,int_part                 ,OPAQUE           ,ADIABATIC    000    000  #   6 adiabatic
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    12.00 0                      # zone base list
