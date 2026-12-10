*Geometry 1.1,GEN,A4_bedroom # tag version, format, zone name
*date Mon Aug  5 17:44:36 2024  # latest file modification 
A4_bedroom describes the bedroom in A4
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,24.20000,5.30000,0.00000  #   1
*vertex,25.20000,5.30000,0.00000  #   2
*vertex,25.20000,6.00000,0.00000  #   3
*vertex,26.90000,6.00000,0.00000  #   4
*vertex,26.90000,9.80000,0.00000  #   5
*vertex,26.50000,9.80000,0.00000  #   6
*vertex,24.20000,9.80000,0.00000  #   7
*vertex,24.20000,8.30000,0.00000  #   8
*vertex,24.20000,6.70000,0.00000  #   9
*vertex,24.20000,5.30000,2.51500  #  10
*vertex,25.20000,5.30000,2.51500  #  11
*vertex,25.20000,6.00000,2.51500  #  12
*vertex,26.90000,6.00000,2.51500  #  13
*vertex,26.90000,9.80000,2.51500  #  14
*vertex,26.50000,9.80000,2.51500  #  15
*vertex,24.20000,9.80000,2.51500  #  16
*vertex,24.20000,8.30000,2.51500  #  17
*vertex,24.20000,6.70000,2.51500  #  18
*vertex,24.40000,5.30000,0.00000  #  19
*vertex,24.40000,5.30000,2.10000  #  20
*vertex,25.00000,5.30000,0.00000  #  21
*vertex,25.00000,5.30000,2.10000  #  22
*vertex,25.40000,6.00000,0.00000  #  23
*vertex,25.40000,6.00000,2.10000  #  24
*vertex,26.70000,6.00000,0.00000  #  25
*vertex,26.70000,6.00000,2.10000  #  26
*vertex,26.10000,9.80000,1.06800  #  27
*vertex,26.10000,9.80000,2.13600  #  28
*vertex,24.90000,9.80000,1.06800  #  29
*vertex,24.90000,9.80000,2.13600  #  30
*vertex,25.94000,9.80000,1.22800  #  31
*vertex,25.06000,9.80000,1.22800  #  32
*vertex,25.06000,9.80000,1.97600  #  33
*vertex,25.94000,9.80000,1.97600  #  34
*vertex,26.60000,9.50000,0.00000  #  35
# 
# tag, number of vertices followed by list of associated vert
*edges,8,1,19,20,22,21,2,11,10  #   1
*edges,4,2,3,12,11  #   2
*edges,8,3,23,24,26,25,4,13,12  #   3
*edges,4,4,5,14,13  #   4
*edges,4,5,6,15,14  #   5
*edges,10,6,7,16,15,28,30,29,27,28,15  #   6
*edges,4,7,8,17,16  #   7
*edges,4,8,9,18,17  #   8
*edges,4,9,1,10,18  #   9
*edges,9,10,11,12,13,14,15,16,17,18  #  10
*edges,13,1,9,8,7,6,5,4,25,23,3,2,21,19  #  11
*edges,4,19,21,22,20  #  12
*edges,4,23,25,26,24  #  13
*edges,10,27,31,34,33,32,31,27,29,30,28  #  14
*edges,4,31,32,33,34  #  15
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,24,008  #   1 to to_bed:A4_hall
*surf,to_wardr_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   2 identical environment
*surf,to_wardr_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   3 identical environment
*surf,to_lliv,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,28,007  #   4 to to_bed:A4_lounge
*surf,struc,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,00,000  #   5 identical environment
*surf,facade,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,47,001  #   6 to facade:A4_balc
*surf,to_dry,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,19,003  #   7 to to_A4_bed:drying
*surf,to_refuse,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,20,004  #   8 to to_a4_bed:refuse
*surf,to_pub,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,23,005  #   9 to to_a4_bed:lobby
*surf,A4_bed_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,A4_bed_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  11 identical environment
*surf,door_a,VERT,to_hall,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,24,017  #  12 to door_f:A4_hall
*surf,door_b,VERT,to_wardr_b,-,-,door,OPAQUE,SIMILAR,00,000  #  13 identical environment
*surf,A4_be_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,47,002  #  14 to A4_be_frame:A4_balc
*surf,A4_be_glass,VERT,A4_be_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,47,003  #  15 to A4_be_glass:A4_balc
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 11,    10.96 0  # zone base list
