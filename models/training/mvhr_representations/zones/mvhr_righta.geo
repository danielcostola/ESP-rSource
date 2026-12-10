*Geometry 1.1,GEN,mvhr_righta                   #  tag file-version, file-format, zone-name
*date Wed Sep 18 17:45:35 2024
mvhr_righta describes 2nd section of right mvhr
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   6.20000   8.00000   0.00000
*vertex   6.40000   8.00000   0.00000
*vertex   6.40000  11.00000   0.00000
*vertex   6.20000  11.00000   0.00000
*vertex   6.20000   8.00000   3.00000           #   5
*vertex   6.40000   8.00000   3.00000
*vertex   6.40000  11.00000   3.00000
*vertex   6.20000  11.00000   3.00000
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
*surf Wall-1       ,VERT    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,ANOTHER      006    003  #   1 to Wall-3:mvhr_right
*surf Wall-2       ,VERT    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf Wall-3       ,VERT    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,ANOTHER      012    001  #   3 to Wall-1:mvhr_rightb
*surf plate        ,VERT    ,-            ,-        ,-        ,exch_plate               ,OPAQUE           ,ANOTHER      009    002  #   4 to plate:mvhr_lefta
*surf Top-5        ,CEIL    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,EXTERIOR     000    000  #   5 external
*surf Base-6       ,FLOR    ,-            ,-        ,-        ,insul_mtl_p              ,OPAQUE           ,EXTERIOR     000    000  #   6 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 0 0.60 0                             # zone base
