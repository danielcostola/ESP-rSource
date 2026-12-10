*Geometry 1.1,GEN,A5_hall # tag version, format, zone name
*date Mon Oct 16 09:19:50 2023  # latest file modification 
A5_hall describes passage of A5
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,36.00000,4.30000,0.00000  #   1
*vertex,36.00000,2.20000,0.00000  #   2
*vertex,34.70000,2.20000,0.00000  #   3
*vertex,34.70000,4.30000,0.00000  #   4
*vertex,33.30000,4.30000,0.00000  #   5
*vertex,32.10000,4.30000,0.00000  #   6
*vertex,32.10000,5.10000,0.00000  #   7
*vertex,32.10000,5.30000,0.00000  #   8
*vertex,33.30000,5.30000,0.00000  #   9
*vertex,35.10000,5.30000,0.00000  #  10
*vertex,36.00000,5.30000,0.00000  #  11
*vertex,36.00000,4.30000,2.51500  #  12
*vertex,36.00000,2.20000,2.51500  #  13
*vertex,34.70000,2.20000,2.51500  #  14
*vertex,34.70000,4.30000,2.51500  #  15
*vertex,33.30000,4.30000,2.51500  #  16
*vertex,32.10000,4.30000,2.51500  #  17
*vertex,32.10000,5.10000,2.51500  #  18
*vertex,32.10000,5.30000,2.51500  #  19
*vertex,33.30000,5.30000,2.51500  #  20
*vertex,35.10000,5.30000,2.51500  #  21
*vertex,36.00000,5.30000,2.51500  #  22
*vertex,35.80000,2.20000,0.00000  #  23
*vertex,35.80000,2.20000,2.10000  #  24
*vertex,35.00000,2.20000,0.00000  #  25
*vertex,35.00000,2.20000,2.10000  #  26
*vertex,34.00000,4.30000,0.00000  #  27
*vertex,34.00000,4.30000,2.10000  #  28
*vertex,33.40000,4.30000,0.00000  #  29
*vertex,33.40000,4.30000,2.10000  #  30
*vertex,33.10000,4.30000,0.00000  #  31
*vertex,33.10000,4.30000,2.10000  #  32
*vertex,32.30000,4.30000,0.00000  #  33
*vertex,32.30000,4.30000,2.10000  #  34
*vertex,32.10000,4.40000,0.00000  #  35
*vertex,32.10000,4.40000,2.10000  #  36
*vertex,32.10000,5.00000,0.00000  #  37
*vertex,32.10000,5.00000,2.10000  #  38
*vertex,32.50000,5.30000,0.00000  #  39
*vertex,32.50000,5.30000,2.10000  #  40
*vertex,33.10000,5.30000,0.00000  #  41
*vertex,33.10000,5.30000,2.10000  #  42
*vertex,35.30000,5.30000,0.00000  #  43
*vertex,35.30000,5.30000,2.10000  #  44
*vertex,35.80000,5.30000,0.00000  #  45
*vertex,35.80000,5.30000,2.10000  #  46
*vertex,35.70000,4.00000,0.00000  #  47
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,12,13  #   1
*edges,8,23,2,13,14,3,25,26,24  #   2
*edges,4,4,3,14,15  #   3
*edges,8,27,4,15,16,5,29,30,28  #   4
*edges,8,31,5,16,17,6,33,34,32  #   5
*edges,8,35,6,17,18,7,37,38,36  #   6
*edges,4,8,7,18,19  #   7
*edges,8,39,8,19,20,9,41,42,40  #   8
*edges,4,10,9,20,21  #   9
*edges,8,43,10,21,22,11,45,46,44  #  10
*edges,4,1,11,22,12  #  11
*edges,11,13,12,22,21,20,19,18,17,16,15,14  #  12
*edges,23,10,43,45,11,1,2,23,25,3,4,27,29,5,31,33,6,35,37,7,8,39,41,9  #  13
*edges,4,25,23,24,26  #  14
*edges,4,29,27,28,30  #  15
*edges,4,33,31,32,34  #  16
*edges,4,37,35,36,38  #  17
*edges,4,41,39,40,42  #  18
*edges,4,45,43,44,46  #  19
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_chase,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,-1,000  #   1 ||< similar+-  -1dC &   0W rad
*surf,to_walkway,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,29,014  #   2 ||< to_walk_A5_h:right_wlk
*surf,to_bath_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,39,006  #   3 ||< to_hall_b:A5_bath
*surf,to_bath_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,39,005  #   4 ||< to_hall_a:A5_bath
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   5 ||< identical environment
*surf,to_kitchen,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,40,006  #   6 ||< to_hall:A5_kitchen
*surf,to_wardr,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   7 ||< identical environment
*surf,to_living,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,42,002  #   8 ||< to_hall:A5_living
*surf,to_br_ward,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   9 ||< identical environment
*surf,to_bedroom,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,41,001  #  10 ||< to_hall:A5_bed
*surf,to_A1_store,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,00,000  #  11 ||< identical environment
*surf,A2_hall_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #  12 ||< identical environment
*surf,A2_hall_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  13 ||< identical environment
*surf,door_a,VERT,to_walkway,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,29,027  #  14 ||< door_A5:right_wlk
*surf,door_b,VERT,to_bath_b,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,39,010  #  15 ||< door_b:A5_bath
*surf,door_c,VERT,to_store,-,-,door,OPAQUE,SIMILAR,00,000  #  16 ||< identical environment
*surf,door_d,VERT,to_kitchen,DOOR,BIDIR,door,OPAQUE,ANOTHER,40,014  #  17 ||< door_d:A5_kitchen
*surf,door_e,VERT,to_living,DOOR,BIDIR,door,OPAQUE,ANOTHER,42,011  #  18 ||< door_a:A5_living
*surf,door_f,VERT,to_bedroom,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,41,011  #  19 ||< door_a:A5_bed
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 13,     6.63 0  # zone base list
