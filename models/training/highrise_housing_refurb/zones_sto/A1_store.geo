*Geometry 1.1,GEN,A1_store # tag version, format, zone name
*date Thu Oct 19 15:21:39 2023  # latest file modification 
A1_store describes store and linen cabinet for Apt 1
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,6.20000,4.30000,0.00000  #   1
*vertex,7.60000,4.30000,0.00000  #   2
*vertex,7.80000,4.30000,0.00000  #   3
*vertex,7.80000,6.50000,0.00000  #   4
*vertex,7.80000,7.50000,0.00000  #   5
*vertex,6.20000,7.50000,0.00000  #   6
*vertex,6.20000,6.50000,0.00000  #   7
*vertex,6.20000,4.30000,2.51500  #   8
*vertex,7.60000,4.30000,2.51500  #   9
*vertex,7.80000,4.30000,2.51500  #  10
*vertex,7.80000,6.50000,2.51500  #  11
*vertex,7.80000,7.50000,2.51500  #  12
*vertex,6.20000,7.50000,2.51500  #  13
*vertex,6.20000,6.50000,2.51500  #  14
*vertex,6.20000,7.30000,0.00000  #  15
*vertex,6.20000,7.30000,2.10000  #  16
*vertex,6.20000,6.70000,0.00000  #  17
*vertex,6.20000,6.70000,2.10000  #  18
*vertex,6.20000,5.50000,0.00000  #  19
*vertex,6.20000,6.30000,0.00000  #  20
*vertex,6.20000,6.30000,2.10000  #  21
*vertex,6.20000,5.50000,2.10000  #  22
*vertex,7.80000,5.30000,0.00000  #  23
*vertex,7.80000,5.30000,2.51500  #  24
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,9,8  #   1
*edges,4,2,3,10,9  #   2
*edges,4,3,23,24,10  #   3
*edges,4,4,5,12,11  #   4
*edges,4,5,6,13,12  #   5
*edges,8,6,15,16,18,17,7,14,13  #   6
*edges,8,7,20,21,22,19,1,8,14  #   7
*edges,8,8,9,10,24,11,12,13,14  #   8
*edges,12,1,19,20,7,17,15,6,5,4,23,3,2  #   9
*edges,4,15,17,18,16  #  10
*edges,4,20,19,22,21  #  11
*edges,4,23,4,11,24  #  12
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_bath,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,05,005  #   1 ||< to_store:A1_bath
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   2 ||< similar+-  -1dC &   0W rad
*surf,to_A2_hall,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,011,011  #   3 ||< to_A1_store:A2_hall
*surf,to_A2_br,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,007,007  #   4 ||< to_a1_lin:A2_bed
*surf,to_kitch,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,07,002  #   5 ||< to_store:A1_kitchen
*surf,to_hall_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,04,008  #   6 ||< to_linen:A1_hall
*surf,to_hall_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,04,007  #   7 ||< to_store:A1_hall
*surf,A1_store_cei,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   8 ||< identical environment
*surf,A1_store_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   9 ||< identical environment
*surf,door_a,VERT,to_hall_a,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,04,020  #  10 ||< door_linen:A1_hall
*surf,door_c,VERT,to_hall_b,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,04,016  #  11 ||< door_c:A1_hall
*surf,to_a2_bra,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,008,008  #  12 ||< to_a1_sto:A2_bed
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 9,     5.12 0  # zone base list
