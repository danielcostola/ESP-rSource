*Geometry 1.1,GEN,refuse # tag version, format, zone name
*date Thu Oct 19 15:28:34 2023  # latest file modification 
refuse describes utility space between walkway and drying
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,20.00000,6.70000,0.00000  #   1
*vertex,22.40000,6.70000,0.00000  #   2
*vertex,23.40000,6.70000,0.00000  #   3
*vertex,24.00000,6.70000,0.00000  #   4
*vertex,24.00000,8.30000,0.00000  #   5
*vertex,23.40000,8.30000,0.00000  #   6
*vertex,20.00000,8.30000,0.00000  #   7
*vertex,20.00000,6.70000,2.51500  #   8
*vertex,22.40000,6.70000,2.51500  #   9
*vertex,23.40000,6.70000,2.51500  #  10
*vertex,24.00000,6.70000,2.51500  #  11
*vertex,24.00000,8.30000,2.51500  #  12
*vertex,23.40000,8.30000,2.51500  #  13
*vertex,20.00000,8.30000,2.51500  #  14
*vertex,22.60000,6.70000,0.00000  #  15
*vertex,22.60000,6.70000,2.10000  #  16
*vertex,23.20000,6.70000,0.00000  #  17
*vertex,23.20000,6.70000,2.10000  #  18
*vertex,23.10000,8.30000,0.00000  #  19
*vertex,23.10000,8.30000,2.10000  #  20
*vertex,22.30000,8.30000,0.00000  #  21
*vertex,22.30000,8.30000,2.10000  #  22
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,9,8  #   1
*edges,8,2,15,16,18,17,3,10,9  #   2
*edges,4,3,4,11,10  #   3
*edges,4,4,5,12,11  #   4
*edges,4,5,6,13,12  #   5
*edges,8,6,19,20,22,21,7,14,13  #   6
*edges,4,7,1,8,14  #   7
*edges,7,8,9,10,11,12,13,14  #   8
*edges,11,1,7,21,19,6,5,4,3,17,15,2  #   9
*edges,4,15,17,18,16  #  10
*edges,4,19,21,22,20  #  11
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_lift,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,21,004  #   1 ||< to+refuse:lifts
*surf,to_public,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,23,007  #   2 ||< to_refuse_b:lobby
*surf,to_chase,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,23,006  #   3 ||< to-refuse_a:lobby
*surf,to_a4_bed,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,008,008  #   4 ||< to_refuse:A4_bedroom
*surf,to_dry_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,19,002  #   5 ||< to_store:drying
*surf,to_dry_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,001,001  #   6 ||< to_refuse:drying
*surf,to_a3_bed,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,004,004  #   7 ||< to_refuse:A3_bedroom
*surf,refuse_ceil,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #   8 ||< identical environment
*surf,refise_flr,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #   9 ||< identical environment
*surf,door_a,VERT,to_public,DOOR,BIDIR,door,OPAQUE,ANOTHER,23,020  #  10 ||< door_refuse:lobby
*surf,door_b,VERT,to_dry_b,DOOR,BIDIR,door,OPAQUE,ANOTHER,010,010  #  11 ||< door_a:drying
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 9,     6.40 0  # zone base list
