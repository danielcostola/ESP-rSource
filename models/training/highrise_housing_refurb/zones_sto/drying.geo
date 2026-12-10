*Geometry 1.1,GEN,drying # tag version, format, zone name
*date Thu Oct 19 15:28:11 2023  # latest file modification 
drying describes a well ventilated drying area
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,20.00000,8.30000,0.00000  #   1
*vertex,23.40000,8.30000,0.00000  #   2
*vertex,24.00000,8.30000,0.00000  #   3
*vertex,24.00000,9.80000,0.00000  #   4
*vertex,24.00000,10.70000,0.00000  #   5
*vertex,20.00000,10.70000,0.00000  #   6
*vertex,20.00000,9.80000,0.00000  #   7
*vertex,20.00000,8.30000,2.51500  #   8
*vertex,23.40000,8.30000,2.51500  #   9
*vertex,24.00000,8.30000,2.51500  #  10
*vertex,24.00000,9.80000,2.51500  #  11
*vertex,24.00000,10.70000,2.51500  #  12
*vertex,20.00000,10.70000,2.51500  #  13
*vertex,20.00000,9.80000,2.51500  #  14
*vertex,22.30000,8.30000,0.00000  #  15
*vertex,22.30000,8.30000,2.10000  #  16
*vertex,23.00000,8.30000,0.00000  #  17
*vertex,23.00000,8.30000,2.10000  #  18
*vertex,23.80000,10.70000,0.30000  #  19
*vertex,23.80000,10.70000,2.13600  #  20
*vertex,20.20000,10.70000,0.30000  #  21
*vertex,20.20000,10.70000,2.13600  #  22
# 
# tag, number of vertices followed by list of associated vert
*edges,8,1,15,16,18,17,2,9,8  #   1
*edges,4,2,3,10,9  #   2
*edges,4,3,4,11,10  #   3
*edges,4,4,5,12,11  #   4
*edges,10,5,6,13,12,20,22,21,19,20,12  #   5
*edges,4,6,7,14,13  #   6
*edges,4,7,1,8,14  #   7
*edges,7,8,9,10,11,12,13,14  #   8
*edges,9,1,7,6,5,4,3,2,17,15  #   9
*edges,4,15,17,18,16  #  10
*edges,4,19,21,22,20  #  11
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_refuse,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,006,006  #   1 ||< to_dry_b:refuse
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,20,005  #   2 ||< to_dry_a:refuse
*surf,to_A4_bed,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,007,007  #   3 ||< to_dry:A4_bedroom
*surf,to_balc_a4,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,47,006  #   4 ||< to_balc_a4:A4_balc
*surf,facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,00,000  #   5 ||< external
*surf,to_balc_a3,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,45,006  #   6 ||< to_balc_a3:A3_balc
*surf,to_bed_a3,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,005,005  #   7 ||< to_dry:A3_bedroom
*surf,dry_ceiling,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #   8 ||< identical environment
*surf,dry_floor,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #   9 ||< identical environment
*surf,door_a,VERT,to_refuse,DOOR,BIDIR,door,OPAQUE,ANOTHER,011,011  #  10 ||< door_b:refuse
*surf,glaze_a,VERT,facade,C-WINDOW,SASH,stair_and_steps,OPAQUE,EXTERIOR,00,000  #  11 ||< external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 9,     9.60 0  # zone base list
