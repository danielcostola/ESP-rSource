*Geometry 1.1,GEN,case_A3_bed # tag version, format, zone name
*date Thu Oct 19 16:09:22 2023  # latest file modification 
case_A3_bed describes heater case for Flat 3 bedroom
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,19.50000,9.50000,0.20000  #   1
*vertex,19.50000,8.70800,0.20000  #   2
*vertex,19.70000,8.70800,0.20000  #   3
*vertex,19.70000,9.50000,0.20000  #   4
*vertex,19.50000,9.50000,0.90000  #   5
*vertex,19.50000,8.70800,0.90000  #   6
*vertex,19.70000,8.70800,0.90000  #   7
*vertex,19.70000,9.50000,0.90000  #   8
*vertex,19.55000,9.45000,0.25000  #   9
*vertex,19.55000,8.76800,0.25000  #  10
*vertex,19.65000,8.76800,0.25000  #  11
*vertex,19.65000,9.45000,0.25000  #  12
*vertex,19.55000,9.45000,0.85000  #  13
*vertex,19.55000,8.76800,0.85000  #  14
*vertex,19.65000,8.76800,0.85000  #  15
*vertex,19.65000,9.45000,0.85000  #  16
*vertex,19.50000,9.50000,0.22000  #  17
*vertex,19.50000,8.70800,0.22000  #  18
*vertex,19.50000,9.50000,0.88000  #  19
*vertex,19.50000,8.70800,0.88000  #  20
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
*surf,front,VERT,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,17,015  #   1 ||< front:A3_bedroom
*surf,right,VERT,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,17,016  #   2 ||< right:A3_bedroom
*surf,to_wall,VERT,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,17,017  #   3 ||< to_wall:A3_bedroom
*surf,left,VERT,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,17,018  #   4 ||< left:A3_bedroom
*surf,top,CEIL,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,17,019  #   5 ||< top:A3_bedroom
*surf,base,FLOR,-,-,-,storage_panel_to_room,OPAQUE,ANOTHER,17,020  #   6 ||< base:A3_bedroom
*surf,inner_fr,VERT,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,68,001  #   7 ||< inner_fr:core_A3_bed
*surf,inner_left,VERT,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,68,002  #   8 ||< inner_left:core_A3_bed
*surf,inner_bk,VERT,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,68,003  #   9 ||< inner_bk:core_A3_bed
*surf,inner_right,VERT,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,68,004  #  10 ||< inner_right:core_A3_bed
*surf,inner_base,CEIL,-,GRILL,CRACK,htcore_case->brick,OPAQUE,ANOTHER,68,005  #  11 ||< inner_base:core_A3_bed
*surf,inner_top,FLOR,-,-,-,htcore_case->brick,OPAQUE,ANOTHER,68,006  #  12 ||< inner_top:core_A3_bed
*surf,low_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,017,021  #  13 ||< low_grill:A3_bedroom
*surf,upper_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,017,022  #  14 ||< upper_grill:A3_bedroom
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 0.23 0  # zone base
