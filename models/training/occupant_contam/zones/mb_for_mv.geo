*Geometry 1.1,GEN,mix_op_man # tag version, format, zone name
*date Thu Sep 28 16:41:52 2023  # latest file modification 
mixing_box is a zonal representation of ahu
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,7.00000,3.00000,3.10000  #   1
*vertex,8.00000,3.00000,3.10000  #   2
*vertex,8.00000,3.60000,3.10000  #   3
*vertex,7.00000,3.60000,3.10000  #   4
*vertex,7.00000,3.00000,3.40000  #   5
*vertex,8.00000,3.00000,3.40000  #   6
*vertex,8.00000,3.60000,3.40000  #   7
*vertex,7.00000,3.60000,3.40000  #   8
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,6,5  #   1
*edges,4,2,3,7,6  #   2
*edges,4,3,4,8,7  #   3
*edges,4,4,1,5,8  #   4
*edges,4,5,6,7,8  #   5
*edges,4,1,4,3,2  #   6
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,mb_o_front,VERT,-,PARTN,-,tank_i_50mmi,OPAQUE,ANOTHER,012,011  #   1 ||< mb_o_front:cl_void_bc
*surf,mb_o_right,VERT,-,PARTN,-,tank_i_50mmi,OPAQUE,ANOTHER,012,012  #   2 ||< mb_o_right:cl_void_bc
*surf,mb_o_back,VERT,-,PARTN,-,tank_i_50mmi,OPAQUE,ANOTHER,012,013  #   3 ||< mb_o_back:cl_void_bc
*surf,mb_o_left,VERT,-,PARTN,-,tank_i_50mmi,OPAQUE,ANOTHER,012,014  #   4 ||< mb_o_left:cl_void_bc
*surf,mb_o_top,CEIL,-,-,-,tank_i_50mmi,OPAQUE,ANOTHER,012,015  #   5 ||< mb_o_top:cl_void_bc
*surf,mb_o_base,FLOR,-,-,-,tank_i_50mmi,OPAQUE,ANOTHER,012,016  #   6 ||< mb_o_base:cl_void_bc
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 6,     0.60 0  # zone base list
