*Geometry 1.1,GEN,core_A6_ha # tag version, format, zone name
*date Thu Oct 19 15:56:04 2023  # latest file modification 
core_A6_ha describes heater core for A6 hall
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,39.15000,4.96800,0.25000  #   1
*vertex,39.15000,5.65000,0.25000  #   2
*vertex,39.15000,5.65000,0.85000  #   3
*vertex,39.15000,4.96800,0.85000  #   4
*vertex,39.25000,5.65000,0.25000  #   5
*vertex,39.25000,5.65000,0.85000  #   6
*vertex,39.25000,4.96800,0.25000  #   7
*vertex,39.25000,4.96800,0.85000  #   8
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,4,3  #   1
*edges,4,5,2,3,6  #   2
*edges,4,7,5,6,8  #   3
*edges,4,1,7,8,4  #   4
*edges,4,1,2,5,7  #   5
*edges,4,3,4,8,6  #   6
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,inner_fr,VERT,-,-,-,htcore_br->case,OPAQUE,ANOTHER,83,007  #   1 ||< inner_fr:case_A6_ha
*surf,inner_left,VERT,-,-,-,htcore_br->case,OPAQUE,ANOTHER,83,008  #   2 ||< inner_left:case_A6_ha
*surf,inner_bk,VERT,-,-,-,htcore_br->case,OPAQUE,ANOTHER,83,009  #   3 ||< inner_bk:case_A6_ha
*surf,inner_right,VERT,-,-,-,htcore_br->case,OPAQUE,ANOTHER,83,010  #   4 ||< inner_right:case_A6_ha
*surf,inner_base,FLOR,-,GRILL,CRACK,htcore_br->case,OPAQUE,ANOTHER,83,011  #   5 ||< inner_base:case_A6_ha
*surf,inner_top,CEIL,-,-,-,htcore_br->case,OPAQUE,ANOTHER,83,012  #   6 ||< inner_top:case_A6_ha
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 0.07 0  # zone base
