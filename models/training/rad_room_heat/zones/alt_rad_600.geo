*Geometry 1.1,GEN,alt_rad_600 # tag version, format, zone name
*date Mon Dec  4 16:28:09 2023  # latest file modification 
alt_rad_600 is an offset 600mm radiant panel
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,7.20000,0.60000,2.70000  #   1
*vertex,10.80000,0.60000,2.70000  #   2
*vertex,10.80000,1.20000,2.70000  #   3
*vertex,7.20000,1.20000,2.70000  #   4
*vertex,7.20000,1.00000,2.70000  #   5
*vertex,7.20000,0.60000,2.75000  #   6
*vertex,10.80000,0.60000,2.75000  #   7
*vertex,10.80000,1.20000,2.75000  #   8
*vertex,7.20000,1.20000,2.75000  #   9
*vertex,7.20000,1.00000,2.75000  #  10
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,7,6  #   1
*edges,4,2,3,8,7  #   2
*edges,4,3,4,9,8  #   3
*edges,4,4,5,10,9  #   4
*edges,4,5,1,6,10  #   5
*edges,5,6,7,8,9,10  #   6
*edges,5,1,5,4,3,2  #   7
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,front_edge,VERT,-,-,-,alum_insu_i,OPAQUE,SIMILAR,000,000  #   1 ||< identical environment
*surf,right_edge,VERT,-,-,-,alum_insu_i,OPAQUE,SIMILAR,00,00  #   2 ||< identical environment
*surf,back_edge,VERT,-,-,-,alum_insu_i,OPAQUE,ANOTHER,02,017  #   3 ||< back_edge_al:plenum
*surf,left_edge,VERT,-,-,-,alum_insu_i,OPAQUE,SIMILAR,00,000  #   4 ||< identical environment
*surf,join_400,VERT,-,-,-,alum_insu_i,OPAQUE,SIMILAR,00,000  #   5 ||< identical environment
*surf,upper,CEIL,-,-,-,alum_insu_i,OPAQUE,ANOTHER,02,015  #   6 ||< upper_alt:plenum
*surf,base,FLOR,-,-,-,alum_panel,OPAQUE,ANOTHER,07,037  #   7 ||< base:alt_rm_600
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 7,     2.16 0  # zone base list
