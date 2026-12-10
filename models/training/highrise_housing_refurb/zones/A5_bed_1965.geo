*Geometry 1.1,GEN,A5_bed # tag version, format, zone name
*date Mon Aug  5 17:44:59 2024  # latest file modification 
A5_bed describes single bed in A5 apartment
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,36.00000,5.30000,0.00000  #   1
*vertex,35.10000,5.30000,0.00000  #   2
*vertex,35.10000,6.00000,0.00000  #   3
*vertex,33.30000,6.00000,0.00000  #   4
*vertex,33.30000,9.90000,0.00000  #   5
*vertex,36.00000,9.90000,0.00000  #   6
*vertex,36.00000,7.50000,0.00000  #   7
*vertex,36.00000,6.50000,0.00000  #   8
*vertex,36.00000,5.30000,2.51500  #   9
*vertex,35.10000,5.30000,2.51500  #  10
*vertex,35.10000,6.00000,2.51500  #  11
*vertex,33.30000,6.00000,2.51500  #  12
*vertex,33.30000,9.90000,2.51500  #  13
*vertex,36.00000,9.90000,2.51500  #  14
*vertex,36.00000,7.50000,2.51500  #  15
*vertex,36.00000,6.50000,2.51500  #  16
*vertex,35.80000,5.30000,0.00000  #  17
*vertex,35.80000,5.30000,2.10000  #  18
*vertex,35.30000,5.30000,0.00000  #  19
*vertex,35.30000,5.30000,2.10000  #  20
*vertex,35.00000,6.00000,0.00000  #  21
*vertex,35.00000,6.00000,2.10000  #  22
*vertex,34.40000,6.00000,0.00000  #  23
*vertex,34.40000,6.00000,2.10000  #  24
*vertex,34.20000,6.00000,0.00000  #  25
*vertex,34.20000,6.00000,2.10000  #  26
*vertex,33.50000,6.00000,0.00000  #  27
*vertex,33.50000,6.00000,2.10000  #  28
*vertex,34.10000,9.90000,1.06800  #  29
*vertex,34.10000,9.90000,2.13600  #  30
*vertex,35.30000,9.90000,1.06800  #  31
*vertex,35.30000,9.90000,2.13600  #  32
*vertex,35.14000,9.90000,1.22800  #  33
*vertex,34.26000,9.90000,1.22800  #  34
*vertex,34.26000,9.90000,1.97600  #  35
*vertex,35.14000,9.90000,1.97600  #  36
*vertex,35.70000,9.50000,0.00000  #  37
# 
# tag, number of vertices followed by list of associated vert
*edges,8,17,1,9,10,2,19,20,18  #   1
*edges,4,3,2,10,11  #   2
*edges,12,21,3,11,12,4,27,28,26,25,23,24,22  #   3
*edges,4,5,4,12,13  #   4
*edges,10,6,5,13,14,32,30,29,31,32,14  #   5
*edges,4,7,6,14,15  #   6
*edges,4,8,7,15,16  #   7
*edges,4,1,8,16,9  #   8
*edges,8,10,9,16,15,14,13,12,11  #   9
*edges,14,8,1,17,19,2,3,21,23,25,27,4,5,6,7  #  10
*edges,4,19,17,18,20  #  11
*edges,4,23,21,22,24  #  12
*edges,4,27,25,26,28  #  13
*edges,10,31,33,36,35,34,33,31,29,30,32  #  14
*edges,4,33,34,35,36  #  15
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,38,010  #   1 to to_bedroom:A5_hall
*surf,to_store_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   2 identical environment
*surf,to_store_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   3 identical environment
*surf,to_liv,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,42,008  #   4 to to_bed:A5_living
*surf,facade,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,46,001  #   5 to facade:A5_balc
*surf,to_a1_kit,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,36,003  #   6 to to_A2_bed:A6_kitchen
*surf,to_a1_lin,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,35,004  #   7 to to_A2_br:A6_store
*surf,to_a1_sto,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,00,000  #   8 identical environment
*surf,A2_bed_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #   9 identical environment
*surf,A2_bed_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,door_a,VERT,to_hall,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,38,019  #  11 to door_f:A5_hall
*surf,door_b,VERT,to_store_b,-,-,door,OPAQUE,SIMILAR,00,000  #  12 identical environment
*surf,door_c,VERT,to_store_b,-,-,door,OPAQUE,SIMILAR,00,000  #  13 identical environment
*surf,A5_be_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,46,002  #  14 to A5_be_frame:A5_balc
*surf,A5_be_glass,VERT,A5_be_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,46,003  #  15 to A5_be_glass:A5_balc
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,    11.16 0  # zone base list
