*Geometry 1.1,GEN,A3_bedroom # tag version, format, zone name
*date Mon Aug  5 17:44:13 2024  # latest file modification 
A3_bedroom describes the bedroom in Apt 3
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,18.90000,5.30000,0.00000  #   1
*vertex,19.80000,5.30000,0.00000  #   2
*vertex,19.80000,6.70000,0.00000  #   3
*vertex,19.80000,8.30000,0.00000  #   4
*vertex,19.80000,9.80000,0.00000  #   5
*vertex,17.10000,9.80000,0.00000  #   6
*vertex,17.10000,6.00000,0.00000  #   7
*vertex,18.90000,6.00000,0.00000  #   8
*vertex,18.90000,5.30000,2.51500  #   9
*vertex,19.80000,5.30000,2.51500  #  10
*vertex,19.80000,6.70000,2.51500  #  11
*vertex,19.80000,8.30000,2.51500  #  12
*vertex,19.80000,9.80000,2.51500  #  13
*vertex,17.10000,9.80000,2.51500  #  14
*vertex,17.10000,6.00000,2.51500  #  15
*vertex,18.90000,6.00000,2.51500  #  16
*vertex,19.10000,5.30000,0.00000  #  17
*vertex,19.10000,5.30000,2.10000  #  18
*vertex,19.60000,5.30000,0.00000  #  19
*vertex,19.60000,5.30000,2.10000  #  20
*vertex,17.30000,6.00000,0.00000  #  21
*vertex,17.30000,6.00000,2.10000  #  22
*vertex,18.70000,6.00000,0.00000  #  23
*vertex,18.70000,6.00000,2.10000  #  24
*vertex,19.00000,9.80000,1.06800  #  25
*vertex,19.00000,9.80000,2.13600  #  26
*vertex,17.70000,9.80000,1.06800  #  27
*vertex,17.70000,9.80000,2.13600  #  28
*vertex,18.84000,9.80000,1.22800  #  29
*vertex,17.86000,9.80000,1.22800  #  30
*vertex,17.86000,9.80000,1.97600  #  31
*vertex,18.84000,9.80000,1.97600  #  32
*vertex,19.50000,9.50000,0.00000  #  33
# 
# tag, number of vertices followed by list of associated vert
*edges,4,8,1,9,16  #   1
*edges,8,1,17,18,20,19,2,10,9  #   2
*edges,4,2,3,11,10  #   3
*edges,4,3,4,12,11  #   4
*edges,4,4,5,13,12  #   5
*edges,10,5,6,14,28,27,25,26,28,14,13  #   6
*edges,4,6,7,15,14  #   7
*edges,8,7,21,22,24,23,8,16,15  #   8
*edges,8,9,10,11,12,13,14,15,16  #   9
*edges,12,8,23,21,7,6,5,4,3,2,19,17,1  #  10
*edges,4,17,19,20,18  #  11
*edges,4,21,23,24,22  #  12
*edges,10,25,29,32,31,30,29,25,27,28,26  #  13
*edges,4,29,30,31,32  #  14
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_wardr_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   1 identical environment
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,16,007  #   2 to to_bed:A3_hall
*surf,to_lift,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,21,005  #   3 to to_a3_bed:lifts
*surf,to_refuse,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,20,007  #   4 to to_a3_bed:refuse
*surf,to_dry,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,19,007  #   5 to to_bed_a3:drying
*surf,facade,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,45,005  #   6 to facade:A3_balc
*surf,to_living,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,18,005  #   7 to to_bed:A3_living
*surf,to_wardr,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   8 identical environment
*surf,A3_bed_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #   9 identical environment
*surf,A3_bed_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,door_a,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,16,020  #  11 to door_br:A3_hall
*surf,door_b,VERT,to_wardr,-,-,door,OPAQUE,SIMILAR,00,000  #  12 identical environment
*surf,A3_be_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,45,003  #  13 to A3_be_frame:A3_balc
*surf,A3_be_glass,VERT,A3_be_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,45,004  #  14 to A3_be_glass:A3_balc
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,    10.89 0  # zone base list
