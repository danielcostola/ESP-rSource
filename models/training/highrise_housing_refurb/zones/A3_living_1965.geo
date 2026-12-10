*Geometry 1.1,GEN,A3_living # tag version, format, zone name
*date Mon Aug  5 17:44:18 2024  # latest file modification 
A3_living describes living room in Apt 3
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,13.90000,5.70000,0.00000  #   1
*vertex,15.70000,5.70000,0.00000  #   2
*vertex,15.70000,5.30000,0.00000  #   3
*vertex,17.10000,5.30000,0.00000  #   4
*vertex,17.10000,6.00000,0.00000  #   5
*vertex,17.10000,9.80000,0.00000  #   6
*vertex,17.10000,10.80000,0.00000  #   7
*vertex,13.90000,10.80000,0.00000  #   8
*vertex,13.90000,5.70000,2.51500  #   9
*vertex,15.70000,5.70000,2.51500  #  10
*vertex,15.70000,5.30000,2.51500  #  11
*vertex,17.10000,5.30000,2.51500  #  12
*vertex,17.10000,6.00000,2.51500  #  13
*vertex,17.10000,9.80000,2.51500  #  14
*vertex,17.10000,10.80000,2.51500  #  15
*vertex,13.90000,10.80000,2.51500  #  16
*vertex,16.30000,5.30000,0.00000  #  17
*vertex,16.30000,5.30000,2.10000  #  18
*vertex,16.90000,5.30000,0.00000  #  19
*vertex,16.90000,5.30000,2.10000  #  20
*vertex,14.10000,5.70000,0.00000  #  21
*vertex,14.10000,5.70000,2.10000  #  22
*vertex,14.60000,5.70000,0.00000  #  23
*vertex,14.60000,5.70000,2.10000  #  24
*vertex,16.60000,10.80000,1.06800  #  25
*vertex,16.60000,10.80000,2.13600  #  26
*vertex,14.20000,10.80000,1.06800  #  27
*vertex,14.20000,10.80000,2.13600  #  28
*vertex,17.10000,9.90000,0.00000  #  29
*vertex,17.10000,10.60000,0.00000  #  30
*vertex,17.10000,10.60000,2.10000  #  31
*vertex,17.10000,9.90000,2.10000  #  32
*vertex,16.44000,10.80000,1.22800  #  33
*vertex,14.36000,10.80000,1.22800  #  34
*vertex,14.36000,10.80000,1.97600  #  35
*vertex,16.44000,10.80000,1.97600  #  36
*vertex,16.80000,9.50000,0.00000  #  37
# 
# tag, number of vertices followed by list of associated vert
*edges,8,1,21,22,24,23,2,10,9  #   1
*edges,4,2,3,11,10  #   2
*edges,8,3,17,18,20,19,4,12,11  #   3
*edges,4,4,5,13,12  #   4
*edges,4,5,6,14,13  #   5
*edges,8,6,29,32,31,30,7,15,14  #   6
*edges,10,7,8,16,28,27,25,26,28,16,15  #   7
*edges,4,8,1,9,16  #   8
*edges,8,9,10,11,12,13,14,15,16  #   9
*edges,14,1,8,7,30,29,6,5,4,19,17,3,2,23,21  #  10
*edges,4,17,19,20,18  #  11
*edges,4,21,23,24,22  #  12
*edges,10,25,33,36,35,34,33,25,27,28,26  #  13
*edges,4,29,30,31,32  #  14
*edges,4,33,34,35,36  #  15
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_wardr,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   1 identical environment
*surf,to-wardr_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   2 identical environment
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,16,009  #   3 to to_liv:A3_hall
*surf,to_br_ward,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   4 identical environment
*surf,to_bed,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,17,007  #   5 to to_living:A3_bedroom
*surf,to_balc,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,45,002  #   6 to to_balc:A3_balc
*surf,facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,000,000  #   7 external
*surf,to_a2_liv,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,13,005  #   8 to to_a3_liv:A2_living
*surf,A3_liv_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #   9 identical environment
*surf,A3_liv_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,door_a,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,16,021  #  11 to door_liv:A3_hall
*surf,door_b,VERT,to_wardr,-,-,door,OPAQUE,SIMILAR,00,000  #  12 identical environment
*surf,frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,EXTERIOR,000,000  #  13 external
*surf,balc_door,VERT,to_balc,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,45,001  #  14 to balc_door:A3_balc
*surf,A3_li_glass,VERT,frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,EXTERIOR,000,000  #  15 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,    16.88 0  # zone base list
