*Geometry 1.1,GEN,main_second                   #  tag file-version, file-format, zone-name
*date Wed Jan 15 07:24:04 2025
simplified elevation of main and second floors
# tag, X co-ord,  Y co-ord,  Z co-ord
*vertex   2.00000   0.00000   2.60000
*vertex  12.00000   0.00000   2.60000
*vertex   2.00000  12.20000   2.60000
*vertex   2.00000   0.00000   8.08500
*vertex  12.00000   0.00000   8.08500           #   5
*vertex  12.00000  12.20000   8.08500
*vertex   2.00000  12.20000   8.08500
*vertex   3.97000  12.20000   3.10000
*vertex   3.43000  12.20000   3.10000
*vertex   3.43000  12.20000   4.94000           #  10
*vertex   3.97000  12.20000   4.94000
*vertex   3.04000  12.20000   3.10000
*vertex   2.50000  12.20000   3.10000
*vertex   2.50000  12.20000   4.94000
*vertex   3.04000  12.20000   4.94000           #  15
*vertex  12.00000   1.00000   3.10000
*vertex  12.00000   3.43000   3.10000
*vertex  12.00000   3.43000   4.94000
*vertex  12.00000   1.00000   4.94000
*vertex  12.00000   1.00000   6.00000           #  20
*vertex  12.00000   3.43000   6.00000
*vertex  12.00000   3.43000   7.64000
*vertex  12.00000   1.00000   7.64000
*vertex  12.00000   8.64000   6.39000
*vertex  12.00000  10.86000   6.39000           #  25
*vertex  12.00000  10.86000   7.64000
*vertex  12.00000   8.64000   7.64000
*vertex   2.00000   2.76000   3.10000
*vertex   2.00000   1.13000   3.10000
*vertex   2.00000   1.13000   4.94000           #  30
*vertex   2.00000   2.76000   4.94000
*vertex   2.00000   2.76000   6.40000
*vertex   2.00000   0.93000   6.40000
*vertex   2.00000   0.93000   7.64000
*vertex   2.00000   2.76000   7.64000           #  35
*vertex   6.00000   0.00000   5.60000
*vertex   7.25000   0.00000   5.60000
*vertex   7.25000   0.00000   6.85000
*vertex   6.00000   0.00000   6.85000
*vertex   2.00000   8.00000   6.40000           #  40
*vertex   2.00000   6.14000   6.40000
*vertex   2.00000   6.14000   7.64000
*vertex   2.00000   8.00000   7.64000
*vertex   4.97000  12.20000   2.60000
*vertex   4.97000  12.20000   5.62000           #  45
*vertex  12.00000  12.20000   5.62000
*vertex  12.00000   6.79000   2.60000
*vertex   4.97000   6.79000   2.60000
*vertex   4.97000   6.79000   5.62000
*vertex  12.00000   6.79000   5.62000           #  50
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,2,5,4,39,38,37,36,39,4
*edges,24,46,25,24,27,26,25,46,6,5,23,22,21,20,23,5,2,16,19,18,17,16,2,47,50
*edges,18,7,6,46,45,44,8,11,10,9,8,44,3,13,12,15,14,13,3
*edges,22,3,28,31,30,29,28,3,1,33,32,35,34,33,1,4,7,40,43,42,41,40,7
*edges,4,4,5,6,7                                #   5
*edges,6,1,3,44,48,47,2
*edges,4,8,9,10,11
*edges,4,12,13,14,15
*edges,4,16,17,18,19
*edges,4,20,21,22,23                            #  10
*edges,4,24,25,26,27
*edges,4,28,29,30,31
*edges,4,32,33,34,35
*edges,4,36,37,38,39
*edges,4,40,41,42,43                            #  15
*edges,4,47,48,49,50
*edges,4,44,45,49,48
*edges,4,45,46,50,49
# 
# surf attributes:
#tag  Surf name    |Position|Child of     |USE type & subtype |Construction name        |Optical name     |Boundary  + attributes      Index & names
*surf Surf-1       ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,EXTERIOR     000    000  #   1 external
*surf Surf-2       ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,EXTERIOR     000    000  #   2 external
*surf Surf-3       ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,EXTERIOR     000    000  #   3 external
*surf Surf-4       ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,EXTERIOR     000    000  #   4 external
*surf ceiling      ,CEIL    ,-            ,-        ,-        ,ceiling                  ,OPAQUE           ,ANOTHER      003    010  #   5 to ceiling:roof
*surf floor        ,FLOR    ,-            ,-        ,-        ,floors                   ,OPAQUE           ,ANOTHER      001    005  #   6 to to_upstairs:basement
*surf W5           ,VERT    ,Surf-3       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #   7 external
*surf W6           ,VERT    ,Surf-3       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #   8 external
*surf W1           ,VERT    ,Surf-2       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #   9 external
*surf W2           ,VERT    ,Surf-2       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #  10 external
*surf W4           ,VERT    ,Surf-2       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #  11 external
*surf W9           ,VERT    ,Surf-4       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #  12 external
*surf W12          ,VERT    ,Surf-4       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #  13 external
*surf W13          ,VERT    ,Surf-1       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #  14 external
*surf W10_11       ,VERT    ,Surf-4       ,-        ,-        ,ccht_window              ,ccht-win         ,EXTERIOR     000    000  #  15 external
*surf garage_in    ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,ANOTHER      004    001  #  16 to main_share:garage
*surf garage_back  ,VERT    ,-            ,-        ,-        ,ccht_wall                ,OPAQUE           ,ANOTHER      004    004  #  17 to garage_back:garage
*surf garage_ceil  ,FLOR    ,-            ,-        ,-        ,exp_flr                  ,OPAQUE           ,ANOTHER      004    005  #  18 to garage_ceiln:garage
# 
*insol 3 0 0 0                                  # default insolation distribution
# 
# shading directives
*shad_calc none                                 # no temporal shading requested
# 
*insol_calc none                                # no insolation requested
# 
*base_list 1 6,    83.97 0                      # zone base list
