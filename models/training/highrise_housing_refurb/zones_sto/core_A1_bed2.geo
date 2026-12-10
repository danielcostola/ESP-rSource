*Geometry 1.1,GEN,core_A1_bed2 # tag version, format, zone name
*date Thu Oct 19 15:43:22 2023  # latest file modification 
core_A1_bed2 describes heater core for Flat A1 Bed 2
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,3.35000,2.76800,0.25000  #   1
*vertex,3.35000,3.45000,0.25000  #   2
*vertex,3.35000,3.45000,0.85000  #   3
*vertex,3.35000,2.76800,0.85000  #   4
*vertex,3.45000,3.45000,0.25000  #   5
*vertex,3.45000,3.45000,0.85000  #   6
*vertex,3.45000,2.76800,0.25000  #   7
*vertex,3.45000,2.76800,0.85000  #   8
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
*surf,inner_fr,VERT,-,-,-,htcore_br->case,OPAQUE,ANOTHER,55,007  #   1 ||< inner_fr:case_A1_bed2
*surf,inner_left,VERT,-,-,-,htcore_br->case,OPAQUE,ANOTHER,55,008  #   2 ||< inner_left:case_A1_bed2
*surf,inner_bk,VERT,-,-,-,htcore_br->case,OPAQUE,ANOTHER,55,009  #   3 ||< inner_bk:case_A1_bed2
*surf,inner_right,VERT,-,-,-,htcore_br->case,OPAQUE,ANOTHER,55,010  #   4 ||< inner_right:case_A1_bed2
*surf,inner_base,FLOR,-,GRILL,CRACK,htcore_br->case,OPAQUE,ANOTHER,55,011  #   5 ||< inner_base:case_A1_bed2
*surf,inner_top,CEIL,-,-,-,htcore_br->case,OPAQUE,ANOTHER,55,012  #   6 ||< inner_top:case_A1_bed2
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 0.07 0  # zone base
