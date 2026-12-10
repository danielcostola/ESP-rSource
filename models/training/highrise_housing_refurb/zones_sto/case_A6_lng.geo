*Geometry 1.1,GEN,case_A6_lng # tag version, format, zone name
*date Thu Oct 19 16:13:38 2023  # latest file modification 
case_A6_lng describes storage heater case
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,43.40000,11.20000,0.20000  #   1
*vertex,43.40000,10.20800,0.20000  #   2
*vertex,43.60000,10.20800,0.20000  #   3
*vertex,43.60000,11.20000,0.20000  #   4
*vertex,43.40000,11.20000,0.90000  #   5
*vertex,43.40000,10.20800,0.90000  #   6
*vertex,43.60000,10.20800,0.90000  #   7
*vertex,43.60000,11.20000,0.90000  #   8
*vertex,43.45000,11.15000,0.25000  #   9
*vertex,43.45000,10.26800,0.25000  #  10
*vertex,43.55000,10.26800,0.25000  #  11
*vertex,43.55000,11.15000,0.25000  #  12
*vertex,43.45000,11.15000,0.85000  #  13
*vertex,43.45000,10.26800,0.85000  #  14
*vertex,43.55000,10.26800,0.85000  #  15
*vertex,43.55000,11.15000,0.85000  #  16
*vertex,43.40000,11.20000,0.22000  #  17
*vertex,43.40000,10.20800,0.22000  #  18
*vertex,43.40000,11.20000,0.88000  #  19
*vertex,43.40000,10.20800,0.88000  #  20
# 
# tag, number of vertices followed by list of associated vert
*edges,4,17,18,20,19  #   1
*edges,6,2,3,7,6,20,18  #   2
*edges,4,3,4,8,7  #   3
*edges,6,4,1,17,19,5,8  #   4
*edges,4,5,6,7,8  #   5
*edges,4,1,4,3,2  #   6
*edges,4,10,9,13,14  #   7
*edges,4,9,12,16,13  #   8
*edges,4,12,11,15,16  #   9
*edges,4,11,10,14,15  #  10
*edges,4,9,10,11,12  #  11
*edges,4,14,13,16,15  #  12
*edges,4,1,2,18,17  #  13
*edges,4,19,20,6,5  #  14
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,front,VERT,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,37,018  #   1 ||< front:A6_living
*surf,right,VERT,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,37,019  #   2 ||< right:A6_living
*surf,to_wall,VERT,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,37,020  #   3 ||< to_wall:A6_living
*surf,left,VERT,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,37,021  #   4 ||< left:A6_living
*surf,top,CEIL,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,37,022  #   5 ||< top:A6_living
*surf,base,FLOR,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,37,023  #   6 ||< base:A6_living
*surf,inner_fr,VERT,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,82,001  #   7 ||< inner_fr:core_A6_lng
*surf,inner_left,VERT,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,82,002  #   8 ||< inner_left:core_A6_lng
*surf,inner_bk,VERT,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,82,003  #   9 ||< inner_bk:core_A6_lng
*surf,inner_right,VERT,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,82,004  #  10 ||< inner_right:core_A6_lng
*surf,inner_base,CEIL,-,GRILL,CRACK,htcore_case->brick,OPAQUE,ANOTHER,82,005  #  11 ||< inner_base:core_A6_lng
*surf,inner_top,FLOR,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,82,006  #  12 ||< inner_top:core_A6_lng
*surf,low_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,037,024  #  13 ||< low_grill:A6_living
*surf,upper_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,037,025  #  14 ||< upper_grill:A6_living
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 0.29 0  # zone base
