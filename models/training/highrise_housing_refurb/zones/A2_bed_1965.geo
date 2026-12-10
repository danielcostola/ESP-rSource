*Geometry 1.1,GEN,A2_bed # tag version, format, zone name
*date Mon Aug  5 17:44:05 2024  # latest file modification 
A2_bed describes the bedroom in Apt 2
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,8.00000,5.30000,0.00000  #   1
*vertex,8.90000,5.30000,0.00000  #   2
*vertex,8.90000,6.00000,0.00000  #   3
*vertex,10.70000,6.00000,0.00000  #   4
*vertex,10.70000,9.90000,0.00000  #   5
*vertex,8.00000,9.90000,0.00000  #   6
*vertex,8.00000,7.50000,0.00000  #   7
*vertex,8.00000,6.50000,0.00000  #   8
*vertex,8.00000,5.30000,2.51500  #   9
*vertex,8.90000,5.30000,2.51500  #  10
*vertex,8.90000,6.00000,2.51500  #  11
*vertex,10.70000,6.00000,2.51500  #  12
*vertex,10.70000,9.90000,2.51500  #  13
*vertex,8.00000,9.90000,2.51500  #  14
*vertex,8.00000,7.50000,2.51500  #  15
*vertex,8.00000,6.50000,2.51500  #  16
*vertex,8.20000,5.30000,0.00000  #  17
*vertex,8.20000,5.30000,2.10000  #  18
*vertex,8.70000,5.30000,0.00000  #  19
*vertex,8.70000,5.30000,2.10000  #  20
*vertex,9.00000,6.00000,0.00000  #  21
*vertex,9.00000,6.00000,2.10000  #  22
*vertex,9.60000,6.00000,0.00000  #  23
*vertex,9.60000,6.00000,2.10000  #  24
*vertex,9.80000,6.00000,0.00000  #  25
*vertex,9.80000,6.00000,2.10000  #  26
*vertex,10.50000,6.00000,0.00000  #  27
*vertex,10.50000,6.00000,2.10000  #  28
*vertex,9.90000,9.90000,1.06800  #  29
*vertex,9.90000,9.90000,2.13600  #  30
*vertex,8.70000,9.90000,1.06800  #  31
*vertex,8.70000,9.90000,2.13600  #  32
*vertex,9.74000,9.90000,1.22800  #  33
*vertex,8.86000,9.90000,1.22800  #  34
*vertex,8.86000,9.90000,1.97600  #  35
*vertex,9.74000,9.90000,1.97600  #  36
# 
# tag, number of vertices followed by list of associated vert
*edges,8,1,17,18,20,19,2,10,9  #   1
*edges,4,2,3,11,10  #   2
*edges,12,3,21,22,24,23,25,26,28,27,4,12,11  #   3
*edges,4,4,5,13,12  #   4
*edges,10,5,6,14,32,31,29,30,32,14,13  #   5
*edges,4,6,7,15,14  #   6
*edges,4,7,8,16,15  #   7
*edges,4,8,1,9,16  #   8
*edges,8,9,10,11,12,13,14,15,16  #   9
*edges,8,1,8,7,6,5,4,3,2  #  10
*edges,4,17,19,20,18  #  11
*edges,4,21,23,24,22  #  12
*edges,4,25,27,28,26  #  13
*edges,10,29,33,36,35,34,33,29,31,32,30  #  14
*edges,4,33,34,35,36  #  15
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,09,010  #   1 to to_bedroom:A2_hall
*surf,to_store_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   2 identical environment
*surf,to_store_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   3 identical environment
*surf,to_liv,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,13,008  #   4 to to_bed:A2_living
*surf,facade,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,44,002  #   5 to facade:A2_balc
*surf,to_a1_kit,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,07,003  #   6 to to_A2_bed:A1_kitchen
*surf,to_a1_lin,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,06,004  #   7 to to_A2_br:A1_store
*surf,to_a1_sto,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,06,012  #   8 to to_a2_bra:A1_store
*surf,A2_bed_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #   9 identical environment
*surf,A2_bed_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,door_a,VERT,to_hall,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,09,019  #  11 to door_f:A2_hall
*surf,door_b,VERT,to_store_b,-,-,door,OPAQUE,SIMILAR,00,000  #  12 identical environment
*surf,door_c,VERT,to_store_b,-,-,door,OPAQUE,SIMILAR,00,000  #  13 identical environment
*surf,A2_be_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,44,003  #  14 to A2_be_frame:A2_balc
*surf,A2_be_glass,VERT,A2_be_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,44,004  #  15 to A2_be_glass:A2_balc
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,    11.16 0  # zone base list
