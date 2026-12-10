*Geometry 1.1,GEN,A6_hall # tag version, format, zone name
*date Mon Aug  5 16:25:20 2024  # latest file modification 
A6_hall describes passage of A6 flat
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,39.40000,4.60000,0.00000  #   1
*vertex,39.40000,3.50000,0.00000  #   2
*vertex,39.40000,2.70000,0.00000  #   3
*vertex,39.40000,2.20000,0.00000  #   4
*vertex,38.20000,2.20000,0.00000  #   5
*vertex,38.20000,4.30000,0.00000  #   6
*vertex,37.80000,4.30000,0.00000  #   7
*vertex,37.80000,7.50000,0.00000  #   8
*vertex,38.40000,7.50000,0.00000  #   9
*vertex,39.40000,7.50000,0.00000  #  10
*vertex,39.40000,4.60000,2.51500  #  11
*vertex,39.40000,3.50000,2.51500  #  12
*vertex,39.40000,2.70000,2.51500  #  13
*vertex,39.40000,2.20000,2.51500  #  14
*vertex,38.20000,2.20000,2.51500  #  15
*vertex,38.20000,4.30000,2.51500  #  16
*vertex,37.80000,4.30000,2.51500  #  17
*vertex,37.80000,7.50000,2.51500  #  18
*vertex,38.40000,7.50000,2.51500  #  19
*vertex,39.40000,7.50000,2.51500  #  20
*vertex,39.20000,2.20000,0.00000  #  21
*vertex,39.20000,2.20000,2.10000  #  22
*vertex,38.40000,2.20000,0.00000  #  23
*vertex,38.40000,2.20000,2.10000  #  24
*vertex,38.20000,2.90000,0.00000  #  25
*vertex,38.20000,2.90000,2.10000  #  26
*vertex,38.20000,3.50000,0.00000  #  27
*vertex,38.20000,3.50000,2.10000  #  28
*vertex,38.60000,7.50000,0.00000  #  29
*vertex,38.60000,7.50000,2.10000  #  30
*vertex,39.20000,7.50000,0.00000  #  31
*vertex,39.20000,7.50000,2.10000  #  32
*vertex,39.40000,6.70000,0.00000  #  33
*vertex,39.40000,6.00000,0.00000  #  34
*vertex,39.40000,6.00000,2.10000  #  35
*vertex,39.40000,6.70000,2.10000  #  36
*vertex,37.80000,7.30000,0.00000  #  37
*vertex,37.80000,6.50000,2.51500  #  38
*vertex,37.80000,6.50000,0.00000  #  39
*vertex,37.80000,6.70000,0.00000  #  40
*vertex,37.80000,6.70000,2.10000  #  41
*vertex,37.80000,7.30000,2.10000  #  42
*vertex,39.40000,4.40000,0.00000  #  43
*vertex,39.40000,3.70000,0.00000  #  44
*vertex,39.40000,3.70000,2.10000  #  45
*vertex,39.40000,4.40000,2.10000  #  46
*vertex,39.10000,5.70000,0.22000  #  47
*vertex,39.10000,4.90800,0.22000  #  48
*vertex,39.10000,4.90800,0.88000  #  49
*vertex,39.10000,5.70000,0.88000  #  50
*vertex,39.10000,4.90800,0.20000  #  51
*vertex,39.30000,4.90800,0.20000  #  52
*vertex,39.30000,4.90800,0.90000  #  53
*vertex,39.10000,4.90800,0.90000  #  54
*vertex,39.30000,5.70000,0.20000  #  55
*vertex,39.30000,5.70000,0.90000  #  56
*vertex,39.10000,5.70000,0.20000  #  57
*vertex,39.10000,5.70000,0.90000  #  58
# 
# tag, number of vertices followed by list of associated vert
*edges,4,3,2,12,13  #   1
*edges,4,4,3,13,14  #   2
*edges,8,21,4,14,15,5,23,24,22  #   3
*edges,8,25,5,15,16,6,27,28,26  #   4
*edges,4,7,6,16,17  #   5
*edges,4,9,8,18,19  #   6
*edges,8,29,9,19,20,10,31,32,30  #   7
*edges,11,12,11,20,19,18,38,17,16,15,14,13  #   8
*edges,23,10,33,34,1,43,44,2,3,4,21,23,5,25,27,6,7,39,40,37,8,9,29,31  #   9
*edges,4,23,21,22,24  #  10
*edges,4,27,25,26,28  #  11
*edges,4,31,29,30,32  #  12
*edges,4,34,33,36,35  #  13
*edges,8,1,34,35,36,33,10,20,11  #  14
*edges,8,8,37,42,41,40,39,38,18  #  15
*edges,4,39,7,17,38  #  16
*edges,4,37,40,41,42  #  17
*edges,4,44,43,46,45  #  18
*edges,8,2,44,45,46,43,1,11,12  #  19
*edges,4,48,47,50,49  #  20
*edges,6,52,51,48,49,54,53  #  21
*edges,4,55,52,53,56  #  22
*edges,6,57,55,56,58,50,47  #  23
*edges,4,54,58,56,53  #  24
*edges,4,55,57,51,52  #  25
*edges,4,51,57,47,48  #  26
*edges,4,49,50,58,54  #  27
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_wardr,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   1 identical environment
*surf,to_stair,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,006,006  #   2 to to_hall:stair_right
*surf,to_walk,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,29,013  #   3 to to_walk_a6:right_wlk
*surf,to_bath,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,34,002  #   4 to to_halla:A6_bath
*surf,to_bath_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,34,001  #   5 to to_hallb:A6_bath
*surf,to_kitch,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,36,001  #   6 to to_hall:A6_kitchen
*surf,to_lounge,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,37,003  #   7 to to_hall:A6_living
*surf,A1_hall_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   8 identical environment
*surf,A1_hall_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   9 identical environment
*surf,door_a,VERT,to_walk,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,29,022  #  10 to door_a6:right_wlk
*surf,door_b,VERT,to_bath,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,34,008  #  11 to door_a:A6_bath
*surf,door_d,VERT,to_lounge,DOOR,BIDIR,door,OPAQUE,ANOTHER,37,013  #  12 to door_a:A6_living
*surf,door_br1,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,32,012  #  13 to door_a:A6_bed1
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,32,007  #  14 to to_hall:A6_bed1
*surf,to_hall_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,35,006  #  15 to to_hall_a:A6_store
*surf,to_hall_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,35,007  #  16 to to_hall_b:A6_store
*surf,door_sto,VERT,to_hall_a,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,35,010  #  17 to door_a:A6_store
*surf,door_b2,VERT,br2_to_hall,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,31,015  #  18 to door_b:A6_bed2
*surf,br2_to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,31,007  #  19 to to_hall:A6_bed2
*surf,front,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,83,001  #  20 to front:case_A6_ha
*surf,right,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,83,002  #  21 to right:case_A6_ha
*surf,to_wall,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,83,003  #  22 to to_wall:case_A6_ha
*surf,left,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,83,004  #  23 to left:case_A6_ha
*surf,top,FLOR,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,83,005  #  24 to top:case_A6_ha
*surf,base,CEIL,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,83,006  #  25 to base:case_A6_ha
*surf,low_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,083,013  #  26 to low_grill:case_A6_ha
*surf,upper_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,083,014  #  27 to upper_grill:case_A6_ha
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 9,     7.80 0  # zone base list
