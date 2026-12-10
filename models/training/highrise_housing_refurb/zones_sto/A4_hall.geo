*Geometry 1.1,GEN,A4_hall # tag version, format, zone name
*date Thu Oct 19 16:10:30 2023  # latest file modification 
A4_hall describes passage in Apt A4
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,24.20000,2.20000,0.00000  #   1
*vertex,25.40000,2.20000,0.00000  #   2
*vertex,25.40000,4.30000,0.00000  #   3
*vertex,26.70000,4.30000,0.00000  #   4
*vertex,28.20000,4.30000,0.00000  #   5
*vertex,28.20000,5.30000,0.00000  #   6
*vertex,26.90000,5.30000,0.00000  #   7
*vertex,25.20000,5.30000,0.00000  #   8
*vertex,24.20000,5.30000,0.00000  #   9
*vertex,24.20000,2.20000,2.51500  #  10
*vertex,25.40000,2.20000,2.51500  #  11
*vertex,25.40000,4.30000,2.51500  #  12
*vertex,26.70000,4.30000,2.51500  #  13
*vertex,28.20000,4.30000,2.51500  #  14
*vertex,28.20000,5.30000,2.51500  #  15
*vertex,26.90000,5.30000,2.51500  #  16
*vertex,25.20000,5.30000,2.51500  #  17
*vertex,24.20000,5.30000,2.51500  #  18
*vertex,24.30000,2.20000,0.00000  #  19
*vertex,24.30000,2.20000,2.10000  #  20
*vertex,25.10000,2.20000,0.00000  #  21
*vertex,25.10000,2.20000,2.10000  #  22
*vertex,26.00000,4.30000,0.00000  #  23
*vertex,26.00000,4.30000,2.10000  #  24
*vertex,26.60000,4.30000,0.00000  #  25
*vertex,26.60000,4.30000,2.10000  #  26
*vertex,26.90000,4.30000,0.00000  #  27
*vertex,26.90000,4.30000,2.10000  #  28
*vertex,28.10000,4.30000,0.00000  #  29
*vertex,28.10000,4.30000,2.10000  #  30
*vertex,28.20000,4.50000,0.00000  #  31
*vertex,28.20000,4.50000,2.10000  #  32
*vertex,28.20000,5.10000,0.00000  #  33
*vertex,28.20000,5.10000,2.10000  #  34
*vertex,27.80000,5.30000,0.00000  #  35
*vertex,27.80000,5.30000,2.10000  #  36
*vertex,27.10000,5.30000,0.00000  #  37
*vertex,27.10000,5.30000,2.10000  #  38
*vertex,25.00000,5.30000,0.00000  #  39
*vertex,25.00000,5.30000,2.10000  #  40
*vertex,24.40000,5.30000,0.00000  #  41
*vertex,24.40000,5.30000,2.10000  #  42
*vertex,25.10000,4.00000,0.22000  #  43
*vertex,25.10000,3.20800,0.22000  #  44
*vertex,25.10000,3.20800,0.88000  #  45
*vertex,25.10000,4.00000,0.88000  #  46
*vertex,25.10000,3.20800,0.20000  #  47
*vertex,25.30000,3.20800,0.20000  #  48
*vertex,25.30000,3.20800,0.90000  #  49
*vertex,25.10000,3.20800,0.90000  #  50
*vertex,25.30000,4.00000,0.20000  #  51
*vertex,25.30000,4.00000,0.90000  #  52
*vertex,25.10000,4.00000,0.20000  #  53
*vertex,25.10000,4.00000,0.90000  #  54
# 
# tag, number of vertices followed by list of associated vert
*edges,8,1,19,20,22,21,2,11,10  #   1
*edges,4,2,3,12,11  #   2
*edges,8,3,23,24,26,25,4,13,12  #   3
*edges,8,4,27,28,30,29,5,14,13  #   4
*edges,8,5,31,32,34,33,6,15,14  #   5
*edges,8,6,35,36,38,37,7,16,15  #   6
*edges,4,7,8,17,16  #   7
*edges,8,8,39,40,42,41,9,18,17  #   8
*edges,4,9,1,10,18  #   9
*edges,9,10,11,12,13,14,15,16,17,18  #  10
*edges,21,1,9,41,39,8,7,37,35,6,33,31,5,29,27,4,25,23,3,2,21,19  #  11
*edges,4,19,21,22,20  #  12
*edges,4,23,25,26,24  #  13
*edges,4,27,29,30,28  #  14
*edges,4,31,33,34,32  #  15
*edges,4,35,37,38,36  #  16
*edges,4,39,41,42,40  #  17
*edges,4,44,43,46,45  #  18
*edges,6,48,47,44,45,50,49  #  19
*edges,4,51,48,49,52  #  20
*edges,6,53,51,52,54,46,43  #  21
*edges,4,50,54,52,49  #  22
*edges,4,51,53,47,48  #  23
*edges,4,47,53,43,44  #  24
*edges,4,45,46,54,50  #  25
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_walk,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,29,003  #   1 ||< to_walk:right_wlk
*surf,to_bath_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,25,006  #   2 ||< to_hall_b:A4_bath
*surf,to_bath_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,25,005  #   3 ||< to_hall_a:A4_bath
*surf,to_linen,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 ||< identical environment
*surf,to_kitchen,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,007,007  #   5 ||< to_hall_a:A4_kitchen
*surf,to_liv,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,001,001  #   6 ||< to_hall:A4_lounge
*surf,to_wardrobe,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   7 ||< identical environment
*surf,to_bed,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,27,001  #   8 ||< to_hall:A4_bedroom
*surf,to_pub,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,004,004  #   9 ||< to_a4_hall:lobby
*surf,A4_hall_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #  10 ||< identical environment
*surf,A4_hall_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  11 ||< identical environment
*surf,door_a,VERT,to_walk,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,29,004  #  12 ||< door_a4_hall:right_wlk
*surf,door_b,VERT,to_bath_b,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,25,010  #  13 ||< door_b:A4_bath
*surf,door_c,VERT,to_linen,-,-,door,OPAQUE,SIMILAR,000,000  #  14 ||< identical environment
*surf,door_d,VERT,to_kitchen,DOOR,BIDIR,door,OPAQUE,ANOTHER,26,014  #  15 ||< door_d:A4_kitchen
*surf,door_e,VERT,to_liv,DOOR,BIDIR,door,OPAQUE,ANOTHER,28,014  #  16 ||< door_e:A4_lounge
*surf,door_f,VERT,to_bed,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,27,012  #  17 ||< door_a:A4_bedroom
*surf,front,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,71,001  #  18 ||< front:case_A4_ha
*surf,right,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,71,002  #  19 ||< right:case_A4_ha
*surf,to_wall,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,71,003  #  20 ||< to_wall:case_A4_ha
*surf,left,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,71,004  #  21 ||< left:case_A4_ha
*surf,top,FLOR,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,71,005  #  22 ||< top:case_A4_ha
*surf,base,CEIL,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,71,006  #  23 ||< base:case_A4_ha
*surf,low_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,071,013  #  24 ||< low_grill:case_A4_ha
*surf,upper_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,071,014  #  25 ||< upper_grill:case_A4_ha
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 11,     6.68 0  # zone base list
