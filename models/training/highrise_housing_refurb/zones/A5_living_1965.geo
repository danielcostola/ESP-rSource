*Geometry 1.1,GEN,A5_living # tag version, format, zone name
*date Mon Aug  5 17:45:01 2024  # latest file modification 
A5_living describes lounge in A5
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,33.30000,6.00000,0.00000  #   1
*vertex,33.30000,5.30000,0.00000  #   2
*vertex,32.10000,5.30000,0.00000  #   3
*vertex,32.10000,5.70000,0.00000  #   4
*vertex,30.30000,5.70000,0.00000  #   5
*vertex,30.30000,10.80000,0.00000  #   6
*vertex,33.50000,10.80000,0.00000  #   7
*vertex,33.50000,9.90000,0.00000  #   8
*vertex,33.30000,6.00000,2.51500  #   9
*vertex,33.30000,5.30000,2.51500  #  10
*vertex,32.10000,5.30000,2.51500  #  11
*vertex,32.10000,5.70000,2.51500  #  12
*vertex,30.30000,5.70000,2.51500  #  13
*vertex,30.30000,10.80000,2.51500  #  14
*vertex,33.50000,10.80000,2.51500  #  15
*vertex,33.50000,9.90000,2.51500  #  16
*vertex,33.10000,5.30000,0.00000  #  17
*vertex,33.10000,5.30000,2.10000  #  18
*vertex,32.40000,5.30000,0.00000  #  19
*vertex,32.40000,5.30000,2.10000  #  20
*vertex,33.50000,10.70000,0.00000  #  21
*vertex,33.50000,10.70000,2.10000  #  22
*vertex,33.50000,10.10000,0.00000  #  23
*vertex,33.50000,10.10000,2.10000  #  24
*vertex,30.60000,10.80000,1.06800  #  25
*vertex,30.60000,10.80000,2.13600  #  26
*vertex,33.00000,10.80000,1.06800  #  27
*vertex,33.00000,10.80000,2.13600  #  28
*vertex,33.30000,9.90000,0.00000  #  29
*vertex,33.30000,9.90000,2.51500  #  30
*vertex,32.84000,10.80000,1.22800  #  31
*vertex,30.76000,10.80000,1.22800  #  32
*vertex,30.76000,10.80000,1.97600  #  33
*vertex,32.84000,10.80000,1.97600  #  34
*vertex,33.00000,9.60000,0.00000  #  35
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,9,10  #   1
*edges,8,17,2,10,11,3,19,20,18  #   2
*edges,4,4,3,11,12  #   3
*edges,4,5,4,12,13  #   4
*edges,4,6,5,13,14  #   5
*edges,10,7,6,14,26,25,27,28,26,14,15  #   6
*edges,8,21,7,15,16,8,23,24,22  #   7
*edges,4,1,29,30,9  #   8
*edges,9,10,9,30,16,15,14,13,12,11  #   9
*edges,13,29,1,2,17,19,3,4,5,6,7,21,23,8  #  10
*edges,4,19,17,18,20  #  11
*edges,4,23,21,22,24  #  12
*edges,10,27,31,34,33,32,31,27,25,26,28  #  13
*edges,4,29,8,16,30  #  14
*edges,4,31,32,33,34  #  15
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_wardr,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   1 identical environment
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,38,008  #   2 to to_living:A5_hall
*surf,to_store_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   3 identical environment
*surf,to_store_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,00,000  #   4 identical environment
*surf,to_a3_liv,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,28,004  #   5 to to_a6_liv:A4_lounge
*surf,facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,000,000  #   6 external
*surf,to_balc,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,46,004  #   7 to to_balc:A5_balc
*surf,to_bed,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,41,004  #   8 to to_liv:A5_bed
*surf,A2_liv_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #   9 identical environment
*surf,A2_liv_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,door_a,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,38,018  #  11 to door_e:A5_hall
*surf,door_b,VERT,to_balc,DOOR,UNDERCUT,single_glaz,SCF8783_06nb,ANOTHER,46,005  #  12 to door_b:A5_balc
*surf,A5_li_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,EXTERIOR,000,000  #  13 external
*surf,filler,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,SIMILAR,00,000  #  14 identical environment
*surf,A5_li_glass,VERT,A5_li_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,EXTERIOR,000,000  #  15 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,    15.96 0  # zone base list
