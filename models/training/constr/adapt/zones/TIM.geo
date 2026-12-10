*Geometry 1.1,GEN,TIM                           #  tag file-version, file-format, zone-name
*date Tue Sep 17 08:56:29 2024
TIM describes a
# tag, X co-ord, Y co-ord, Z co-ord
*vertex  3.00000  0.00000  0.00000
*vertex  6.00000  0.00000  0.00000
*vertex  6.00000  0.01000  0.00000
*vertex  3.00000  0.01000  0.00000
*vertex  3.00000  0.00000  2.20000              #   5
*vertex  6.00000  0.00000  2.20000
*vertex  6.00000  0.01000  2.20000
*vertex  3.00000  0.01000  2.20000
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
*surf south        ,VERT    ,-            ,-        ,-        ,TI_glazing               ,DCTIM_blind      ,EXTERIOR     000    000  #   1 external
*surf east         ,VERT    ,-            ,-        ,-        ,dummy_surf               ,OPAQUE           ,ADIABATIC    000    000  #   2 adiabatic
*surf living       ,VERT    ,-            ,-        ,-        ,mass_wall                ,OPAQUE           ,ANOTHER      005    011  #   3 to TIM:liv_room
*surf west         ,VERT    ,-            ,-        ,-        ,dummy_surf               ,OPAQUE           ,ADIABATIC    000    000  #   4 adiabatic
*surf roof         ,CEIL    ,-            ,-        ,-        ,dummy_surf               ,OPAQUE           ,ADIABATIC    000    000  #   5 adiabatic
*surf floor        ,FLOR    ,-            ,-        ,-        ,dummy_surf               ,OPAQUE           ,ADIABATIC    000    000  #   6 adiabatic
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,     0.03 0                      # zone base list
