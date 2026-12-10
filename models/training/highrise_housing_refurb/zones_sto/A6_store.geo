*Geometry 1.1,GEN,A6_store # tag version, format, zone name
*date Thu Oct 19 15:36:15 2023  # latest file modification 
A6_store describes a store for apt A6
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,37.80000,4.30000,0.00000  #   1
*vertex,36.40000,4.30000,0.00000  #   2
*vertex,36.20000,4.30000,0.00000  #   3
*vertex,36.20000,6.50000,0.00000  #   4
*vertex,36.20000,7.50000,0.00000  #   5
*vertex,37.80000,7.50000,0.00000  #   6
*vertex,37.80000,6.50000,0.00000  #   7
*vertex,37.80000,4.30000,2.51500  #   8
*vertex,36.40000,4.30000,2.51500  #   9
*vertex,36.20000,4.30000,2.51500  #  10
*vertex,36.20000,6.50000,2.51500  #  11
*vertex,36.20000,7.50000,2.51500  #  12
*vertex,37.80000,7.50000,2.51500  #  13
*vertex,37.80000,6.50000,2.51500  #  14
*vertex,37.80000,7.30000,0.00000  #  15
*vertex,37.80000,7.30000,2.10000  #  16
*vertex,37.80000,6.70000,0.00000  #  17
*vertex,37.80000,6.70000,2.10000  #  18
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,8,9  #   1
*edges,4,3,2,9,10  #   2
*edges,4,4,3,10,11  #   3
*edges,4,5,4,11,12  #   4
*edges,4,6,5,12,13  #   5
*edges,8,15,6,13,14,7,17,18,16  #   6
*edges,4,1,7,14,8  #   7
*edges,7,9,8,14,13,12,11,10  #   8
*edges,9,7,1,2,3,4,5,6,15,17  #   9
*edges,4,17,15,16,18  #  10
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_bath,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,34,005  #   1 ||< to_store:A6_bath
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   2 ||< similar+-  -1dC &   0W rad
*surf,to_A2_hall,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #   3 ||< identical environment
*surf,to_A2_br,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,007,007  #   4 ||< to_a1_lin:A5_bed
*surf,to_kitch,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,36,002  #   5 ||< to_store:A6_kitchen
*surf,to_hall_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,33,015  #   6 ||< to_hall_a:A6_hall
*surf,to_hall_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,33,016  #   7 ||< to_hall_b:A6_hall
*surf,A1_store_cei,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   8 ||< identical environment
*surf,A1_store_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   9 ||< identical environment
*surf,door_a,VERT,to_hall_a,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,33,017  #  10 ||< door_sto:A6_hall
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 9,     5.12 0  # zone base list
