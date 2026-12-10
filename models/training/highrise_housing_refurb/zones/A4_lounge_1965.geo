*Geometry 1.1,GEN,A4_lounge # tag version, format, zone name
*date Mon Aug  5 17:44:37 2024  # latest file modification 
A4_lounge describes living room in apt A4
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,26.90000,5.30000,0.00000  #   1
*vertex,28.10000,5.30000,0.00000  #   2
*vertex,28.10000,5.70000,0.00000  #   3
*vertex,30.00000,5.70000,0.00000  #   4
*vertex,30.00000,10.70000,0.00000  #   5
*vertex,26.90000,10.70000,0.00000  #   6
*vertex,26.90000,9.80000,0.00000  #   7
*vertex,26.90000,6.00000,0.00000  #   8
*vertex,26.90000,5.30000,2.51500  #   9
*vertex,28.10000,5.30000,2.51500  #  10
*vertex,28.10000,5.70000,2.51500  #  11
*vertex,30.00000,5.70000,2.51500  #  12
*vertex,30.00000,10.70000,2.51500  #  13
*vertex,26.90000,10.70000,2.51500  #  14
*vertex,26.90000,9.80000,2.51500  #  15
*vertex,26.90000,6.00000,2.51500  #  16
*vertex,26.90000,10.60000,0.00000  #  17
*vertex,26.90000,10.60000,2.10000  #  18
*vertex,26.90000,10.00000,0.00000  #  19
*vertex,26.90000,10.00000,2.10000  #  20
*vertex,29.30000,5.70000,0.00000  #  21
*vertex,29.30000,5.70000,2.10000  #  22
*vertex,29.80000,5.70000,0.00000  #  23
*vertex,29.80000,5.70000,2.10000  #  24
*vertex,29.70000,10.70000,1.06800  #  25
*vertex,29.70000,10.70000,2.13600  #  26
*vertex,27.30000,10.70000,1.06800  #  27
*vertex,27.30000,10.70000,2.13600  #  28
*vertex,27.80000,5.30000,0.00000  #  29
*vertex,27.10000,5.30000,0.00000  #  30
*vertex,27.10000,5.30000,2.10000  #  31
*vertex,27.80000,5.30000,2.10000  #  32
*vertex,29.54000,10.70000,1.22800  #  33
*vertex,27.46000,10.70000,1.22800  #  34
*vertex,27.46000,10.70000,1.97600  #  35
*vertex,29.54000,10.70000,1.97600  #  36
*vertex,29.70000,10.40000,0.00000  #  37
# 
# tag, number of vertices followed by list of associated vert
*edges,8,1,30,31,32,29,2,10,9  #   1
*edges,4,2,3,11,10  #   2
*edges,8,3,21,22,24,23,4,12,11  #   3
*edges,4,4,5,13,12  #   4
*edges,10,5,6,14,13,26,28,27,25,26,13  #   5
*edges,8,6,17,18,20,19,7,15,14  #   6
*edges,4,7,8,16,15  #   7
*edges,4,8,1,9,16  #   8
*edges,8,9,10,11,12,13,14,15,16  #   9
*edges,14,1,8,7,19,17,6,5,4,23,21,3,2,29,30  #  10
*edges,4,17,19,20,18  #  11
*edges,4,21,23,24,22  #  12
*edges,10,25,33,36,35,34,33,25,27,28,26  #  13
*edges,4,30,29,32,31  #  14
*edges,4,33,34,35,36  #  15
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,24,006  #   1 to to_liv:A4_hall
*surf,to_wardr_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   2 identical environment
*surf,to_ward_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   3 identical environment
*surf,to_a6_liv,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,42,005  #   4 to to_a3_liv:A5_living
*surf,facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,000,000  #   5 external
*surf,to_balc,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,47,004  #   6 to to_balc:A4_balc
*surf,to_bed,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,27,004  #   7 to to_lliv:A4_bedroom
*surf,to_wardr_c,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   8 identical environment
*surf,A4_liv_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #   9 identical environment
*surf,A4_liv_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,door_a,VERT,to_balc,DOOR,UNDERCUT,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,47,005  #  11 to door_a:A4_balc
*surf,door_b,VERT,to_ward_b,-,-,door,OPAQUE,SIMILAR,00,000  #  12 identical environment
*surf,A4_liv_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,EXTERIOR,000,000  #  13 external
*surf,door_e,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,24,016  #  14 to door_e:A4_hall
*surf,A4_li_glass,VERT,A4_liv_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,EXTERIOR,000,000  #  15 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,    15.98 0  # zone base list
