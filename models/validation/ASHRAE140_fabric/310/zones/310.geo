*Geometry 1.1,GEN,310 # tag version, format, zone name
*date Thu May 18 12:21:08 2017  # latest file modification 
310 describes a...
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,0.00000,0.00000,0.00000  #   1
*vertex,8.00000,0.00000,0.00000  #   2
*vertex,0.00000,0.00000,2.70000  #   3
*vertex,8.00000,0.00000,2.70000  #   4
*vertex,0.00000,6.00000,0.00000  #   5
*vertex,8.00000,6.00000,0.00000  #   6
*vertex,0.00000,6.00000,2.70000  #   7
*vertex,8.00000,6.00000,2.70000  #   8
*vertex,0.00000,4.50000,0.20000  #   9
*vertex,0.00000,1.50000,0.20000  #  10
*vertex,0.00000,1.50000,2.20000  #  11
*vertex,0.00000,4.50000,2.20000  #  12
*vertex,8.00000,1.50000,0.20000  #  13
*vertex,8.00000,4.50000,0.20000  #  14
*vertex,8.00000,4.50000,2.20000  #  15
*vertex,8.00000,1.50000,2.20000  #  16
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,4,3  #  1
*edges,10,2,6,8,4,2,13,16,15,14,13  #  2
*edges,4,6,5,7,8  #  3
*edges,10,5,1,3,7,5,9,12,11,10,9  #  4
*edges,4,3,4,8,7  #  5
*edges,4,5,6,2,1  #  6
*edges,4,9,10,11,12  #  7
*edges,4,13,14,15,16  #  8
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,South_Wall,VERT,-,-,-,LWextwall6,OPAQUE,EXTERIOR,0,0  #   1 ||< external
*surf,East_Wall,VERT,-,-,-,LWextwall6,OPAQUE,EXTERIOR,0,0  #   2 ||< external
*surf,North_Wall,VERT,-,-,-,LWextwall6,OPAQUE,EXTERIOR,0,0  #   3 ||< external
*surf,West_Wall,VERT,-,-,-,LWextwall6,OPAQUE,EXTERIOR,0,0  #   4 ||< external
*surf,Roof,CEIL,-,-,-,LWroof6,OPAQUE,EXTERIOR,0,0  #   5 ||< external
*surf,Floor,FLOR,-,-,-,LWfloor6,OPAQUE,EXTERIOR,0,0  #   6 ||< external
*surf,WestWindow,VERT,West_Wall,-,-,dg_glazing,DG_Bestest,EXTERIOR,0,0  #   7 ||< external
*surf,EastWindow,VERT,East_Wall,-,-,dg_glazing,DG_Bestest,EXTERIOR,0,0  #   8 ||< external
# 
*insol,3,0,0,0  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable   8 # list of surfs
  1  2  3  4  5  6  7  8
# 
*insol_calc,all_applicable   2 # insolation sources
  7  8
# 
*base_list,1,9,    48.00 0  # zone base list
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20 # geometric blocks
*obs,9.0010,1.5000,2.7000,3.0000,1.0000,0.0010,90.00,1.00,B1,NONE  # block   1
*obs,9.0010,1.5000,0.0000,0.0010,1.0000,2.7000,90.00,1.00,B2,NONE  # block   2
*obs,9.0010,4.5000,0.0000,0.0010,1.0000,2.7000,90.00,1.00,B3,NONE  # block   3
*obs,-0.0010,1.5000,2.7000,3.0000,1.0000,0.0010,90.00,1.00,B4,NONE  # block   4
*obs,-0.0010,1.4990,0.0000,0.0010,1.0000,2.7000,90.00,1.00,B5,NONE  # block   5
*obs,-0.0010,4.5000,0.0000,0.0010,1.0000,2.7000,90.00,1.00,B6,NONE  # block   6
*end_block
