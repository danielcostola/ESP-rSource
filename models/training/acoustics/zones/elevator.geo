*Geometry 1.1,GEN,elevator                      #  tag file-version, file-format, zone-name
*date Tue Sep 17 18:15:06 2024
elevator describes an elevator shaft
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   1.20000  -0.80000   0.95000
*vertex   1.20000   3.30000   0.95000
*vertex  -0.10000   3.30000   0.95000
*vertex  -0.10000  -0.80000   0.95000
*vertex   1.20000  -0.80000   3.80000           #   5
*vertex   1.20000   3.30000   3.80000
*vertex  -0.10000   3.30000   3.80000
*vertex  -0.10000  -0.80000   3.80000
*vertex   1.20000  -0.80000   3.55000
*vertex   1.20000   3.30000   3.55000           #  10
*vertex   1.20000   3.30000   6.40000
*vertex   1.20000  -0.80000   6.40000
*vertex  -0.10000   3.30000   6.65000
*vertex   1.20000   3.30000   6.65000
*vertex  -0.10000  -0.80000   6.65000           #  15
*vertex   1.20000  -0.80000   6.65000
*vertex   1.20000   3.30000   9.25000
*vertex   1.20000  -0.80000   9.25000
*vertex  -0.10000   3.30000   9.50000
*vertex   1.20000   3.30000   9.50000           #  20
*vertex  -0.10000  -0.80000   9.50000
*vertex   1.20000  -0.80000   9.50000
*vertex   1.20000   3.30000  12.10000
*vertex   1.20000  -0.80000  12.10000
*vertex  -0.10000   3.30000  12.35000           #  25
*vertex   1.20000   3.30000  12.35000
*vertex  -0.10000  -0.80000  12.35000
*vertex   1.20000  -0.80000  12.35000
*vertex   1.20000   3.30000  14.95000
*vertex   1.20000  -0.80000  14.95000           #  30
*vertex  -0.10000   3.30000  15.20000
*vertex   1.20000   3.30000  15.20000
*vertex  -0.10000  -0.80000  15.20000
*vertex   1.20000  -0.80000  15.20000
# 
# tag, number of vertices followed by list of associated vert
*edges,5,2,3,7,6,10
*edges,4,3,4,8,7
*edges,5,4,1,9,5,8
*edges,4,1,4,3,2
*edges,4,1,2,10,9                               #   5
*edges,4,9,10,6,5
*edges,4,5,6,11,12
*edges,5,6,7,13,14,11
*edges,4,7,8,15,13
*edges,5,8,5,12,16,15                           #  10
*edges,4,12,11,14,16
*edges,4,16,14,17,18
*edges,5,14,13,19,20,17
*edges,4,13,15,21,19
*edges,5,15,16,18,22,21                         #  15
*edges,4,18,17,20,22
*edges,4,22,20,23,24
*edges,5,20,19,25,26,23
*edges,4,19,21,27,25
*edges,5,21,22,24,28,27                         #  20
*edges,4,24,23,26,28
*edges,4,28,26,29,30
*edges,5,26,25,31,32,29
*edges,4,25,27,33,31
*edges,5,27,28,30,34,33                         #  25
*edges,4,34,32,31,33
*edges,4,30,29,32,34
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf gr_back      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf gr_left      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf gr_front     ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf base         ,FLOR    ,-            ,-        ,-        ,concrete                 ,OPAQUE           ,GROUND       001    000  #   4 ground profile  1
*surf l0-to-atria  ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,ANOTHER      002    020  #   5 to F0_elev_gr:atria
*surf L0_L1_struc  ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,SIMILAR      000    000  #   6 identical environment
*surf l1_to_atria  ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,ANOTHER      002    042  #   7 to F1_west:atria
*surf l1_back      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #   8 external
*surf l1_left      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #   9 external
*surf l1_front     ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  10 external
*surf fill_l1-l2   ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,SIMILAR      000    000  #  11 identical environment
*surf l2-to_atria  ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,ANOTHER      002    064  #  12 to F2_west:atria
*surf l2_back      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  13 external
*surf l2_left      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  14 external
*surf l2_front     ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  15 external
*surf fill_l2-l3   ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,SIMILAR      000    000  #  16 identical environment
*surf l3_to_atria  ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,ANOTHER      002    086  #  17 to F3_west:atria
*surf l3_back      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  18 external
*surf l3_left      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  19 external
*surf l3_front     ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  20 external
*surf fill_l3-l4   ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,SIMILAR      000    000  #  21 identical environment
*surf l4_to_atria  ,VERT    ,-            ,-        ,-        ,Int_wall                 ,OPAQUE           ,ANOTHER      002    108  #  22 to F4_west:atria
*surf l4_back      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  23 external
*surf l4_left      ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  24 external
*surf l4_front     ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  25 external
*surf l4_roof      ,CEIL    ,-            ,-        ,-        ,concrete                 ,OPAQUE           ,EXTERIOR     000    000  #  26 external
*surf right_ext    ,VERT    ,-            ,-        ,-        ,Facade_vent              ,OPAQUE           ,EXTERIOR     000    000  #  27 external
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 5,    15.99 0                      # zone base list
