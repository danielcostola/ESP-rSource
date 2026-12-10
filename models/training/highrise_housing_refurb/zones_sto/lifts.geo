*Geometry 1.1,GEN,lifts # tag version, format, zone name
*date Thu Oct 19 15:28:56 2023  # latest file modification 
lifts describes space for service and public lifts
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,20.50000,2.20000,0.00000  #   1
*vertex,22.40000,2.20000,0.00000  #   2
*vertex,22.40000,4.40000,0.00000  #   3
*vertex,22.40000,6.70000,0.00000  #   4
*vertex,20.00000,6.70000,0.00000  #   5
*vertex,20.00000,5.30000,0.00000  #   6
*vertex,20.00000,4.60000,0.00000  #   7
*vertex,20.70000,4.60000,0.00000  #   8
*vertex,20.70000,3.00000,0.00000  #   9
*vertex,20.50000,3.00000,0.00000  #  10
*vertex,20.50000,2.20000,2.51500  #  11
*vertex,22.40000,2.20000,2.51500  #  12
*vertex,22.40000,4.40000,2.51500  #  13
*vertex,22.40000,6.70000,2.51500  #  14
*vertex,20.00000,6.70000,2.51500  #  15
*vertex,20.00000,5.30000,2.51500  #  16
*vertex,20.00000,4.60000,2.51500  #  17
*vertex,20.70000,4.60000,2.51500  #  18
*vertex,20.70000,3.00000,2.51500  #  19
*vertex,20.50000,3.00000,2.51500  #  20
*vertex,22.40000,3.20000,0.00000  #  21
*vertex,22.40000,3.20000,2.10000  #  22
*vertex,22.40000,4.10000,0.00000  #  23
*vertex,22.40000,4.10000,2.10000  #  24
*vertex,22.40000,4.90000,0.00000  #  25
*vertex,22.40000,4.90000,2.10000  #  26
*vertex,22.40000,6.00000,0.00000  #  27
*vertex,22.40000,6.00000,2.10000  #  28
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,12,11  #   1
*edges,8,2,21,22,24,23,3,13,12  #   2
*edges,8,3,25,26,28,27,4,14,13  #   3
*edges,4,4,5,15,14  #   4
*edges,4,5,6,16,15  #   5
*edges,4,6,7,17,16  #   6
*edges,4,7,8,18,17  #   7
*edges,4,8,9,19,18  #   8
*edges,4,9,10,20,19  #   9
*edges,4,10,1,11,20  #  10
*edges,10,11,12,13,14,15,16,17,18,19,20  #  11
*edges,14,10,9,8,7,6,5,4,27,25,3,23,21,2,1  #  12
*edges,4,21,23,24,22  #  13
*edges,4,25,27,28,26  #  14
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_pub_a,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,23,010  #   1 ||< to_lift_c:lobby
*surf,to_pub_b,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,23,009  #   2 ||< to_lift_b:lobby
*surf,to_pub_c,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,23,008  #   3 ||< to_lift_a:lobby
*surf,to+refuse,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,20,001  #   4 ||< to_lift:refuse
*surf,to_a3_bed,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,003,003  #   5 ||< to_lift:A3_bedroom
*surf,to_a3_hall,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,006,006  #   6 ||< to_lift_c:A3_hall
*surf,to_a3_clo_a,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,005,005  #   7 ||< to_lift_b:A3_hall
*surf,to_a3_clo_b,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,004,004  #   8 ||< to_lift_a:A3_hall
*surf,to_a3_clo_c,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #   9 ||< identical environment
*surf,to_DR,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #  10 ||< identical environment
*surf,lift_upper,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  11 ||< identical environment
*surf,lift_lower,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  12 ||< identical environment
*surf,door_a,VERT,to_pub_b,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,23,018  #  13 ||< door_lift_a:lobby
*surf,door_b,VERT,to_pub_c,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,23,019  #  14 ||< door_b:lobby
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 12,     9.28 0  # zone base list
