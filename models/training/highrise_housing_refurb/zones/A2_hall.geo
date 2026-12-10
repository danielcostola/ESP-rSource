*Geometry 1.1,GEN,A2_hall # tag version, format, zone name
*date Thu Oct 19 14:32:12 2023  # latest file modification 
A2_hall describes passage in Apt 2
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,8.00000,4.30000,0.00000  #   1
*vertex,8.00000,2.20000,0.00000  #   2
*vertex,9.30000,2.20000,0.00000  #   3
*vertex,9.30000,4.30000,0.00000  #   4
*vertex,10.70000,4.30000,0.00000  #   5
*vertex,11.90000,4.30000,0.00000  #   6
*vertex,11.90000,5.10000,0.00000  #   7
*vertex,11.90000,5.30000,0.00000  #   8
*vertex,10.70000,5.30000,0.00000  #   9
*vertex,8.90000,5.30000,0.00000  #  10
*vertex,8.00000,5.30000,0.00000  #  11
*vertex,8.00000,4.30000,2.51500  #  12
*vertex,8.00000,2.20000,2.51500  #  13
*vertex,9.30000,2.20000,2.51500  #  14
*vertex,9.30000,4.30000,2.51500  #  15
*vertex,10.70000,4.30000,2.51500  #  16
*vertex,11.90000,4.30000,2.51500  #  17
*vertex,11.90000,5.10000,2.51500  #  18
*vertex,11.90000,5.30000,2.51500  #  19
*vertex,10.70000,5.30000,2.51500  #  20
*vertex,8.90000,5.30000,2.51500  #  21
*vertex,8.00000,5.30000,2.51500  #  22
*vertex,8.20000,2.20000,0.00000  #  23
*vertex,8.20000,2.20000,2.10000  #  24
*vertex,9.00000,2.20000,0.00000  #  25
*vertex,9.00000,2.20000,2.10000  #  26
*vertex,10.00000,4.30000,0.00000  #  27
*vertex,10.00000,4.30000,2.10000  #  28
*vertex,10.60000,4.30000,0.00000  #  29
*vertex,10.60000,4.30000,2.10000  #  30
*vertex,10.90000,4.30000,0.00000  #  31
*vertex,10.90000,4.30000,2.10000  #  32
*vertex,11.70000,4.30000,0.00000  #  33
*vertex,11.70000,4.30000,2.10000  #  34
*vertex,11.90000,4.40000,0.00000  #  35
*vertex,11.90000,4.40000,2.10000  #  36
*vertex,11.90000,5.00000,0.00000  #  37
*vertex,11.90000,5.00000,2.10000  #  38
*vertex,11.50000,5.30000,0.00000  #  39
*vertex,11.50000,5.30000,2.10000  #  40
*vertex,10.90000,5.30000,0.00000  #  41
*vertex,10.90000,5.30000,2.10000  #  42
*vertex,8.70000,5.30000,0.00000  #  43
*vertex,8.70000,5.30000,2.10000  #  44
*vertex,8.20000,5.30000,0.00000  #  45
*vertex,8.20000,5.30000,2.10000  #  46
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,13,12  #   1
*edges,8,2,23,24,26,25,3,14,13  #   2
*edges,4,3,4,15,14  #   3
*edges,8,4,27,28,30,29,5,16,15  #   4
*edges,8,5,31,32,34,33,6,17,16  #   5
*edges,8,6,35,36,38,37,7,18,17  #   6
*edges,4,7,8,19,18  #   7
*edges,8,8,39,40,42,41,9,20,19  #   8
*edges,4,9,10,21,20  #   9
*edges,8,10,43,44,46,45,11,22,21  #  10
*edges,4,11,1,12,22  #  11
*edges,11,12,13,14,15,16,17,18,19,20,21,22  #  12
*edges,11,11,10,9,8,7,6,5,4,3,2,1  #  13
*edges,4,23,25,26,24  #  14
*edges,4,27,29,30,28  #  15
*edges,4,31,33,34,32  #  16
*edges,4,35,37,38,36  #  17
*edges,4,39,41,42,40  #  18
*edges,4,43,45,46,44  #  19
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_chase,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,-1,000  #   1 ||< similar+-  -1dC &   0W rad
*surf,to_walkway,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,22,016  #   2 ||< to_a2_hall:left_galery
*surf,to_bath_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,10,006  #   3 ||< to_hall_b:A2_bath
*surf,to_bath_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,10,005  #   4 ||< to_hall_a:A2_bath
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   5 ||< identical environment
*surf,to_kitchen,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,11,006  #   6 ||< to_hall:A2_kitchen
*surf,to_wardr,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   7 ||< identical environment
*surf,to_living,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,13,002  #   8 ||< to_hall:A2_living
*surf,to_br_ward,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   9 ||< identical environment
*surf,to_bedroom,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,12,001  #  10 ||< to_hall:A2_bed
*surf,to_A1_store,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,06,003  #  11 ||< to_A2_hall:A1_store
*surf,A2_hall_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #  12 ||< identical environment
*surf,A2_hall_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  13 ||< identical environment
*surf,door_a,VERT,to_walkway,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,22,030  #  14 ||< door_a2_hall:left_galery
*surf,door_b,VERT,to_bath_b,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,10,010  #  15 ||< door_b:A2_bath
*surf,door_c,VERT,to_store,-,-,door,OPAQUE,SIMILAR,00,000  #  16 ||< identical environment
*surf,door_d,VERT,to_kitchen,DOOR,BIDIR,door,OPAQUE,ANOTHER,11,014  #  17 ||< door_d:A2_kitchen
*surf,door_e,VERT,to_living,DOOR,BIDIR,door,OPAQUE,ANOTHER,13,011  #  18 ||< door_a:A2_living
*surf,door_f,VERT,to_bedroom,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,12,011  #  19 ||< door_a:A2_bed
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 13,     6.63 0  # zone base list
