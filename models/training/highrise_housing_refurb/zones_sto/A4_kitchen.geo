*Geometry 1.1,GEN,A4_kitchen # tag version, format, zone name
*date Mon Aug  5 16:54:13 2024  # latest file modification 
A4_kitchen describes small kitchen in A4 adj to walkway
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,27.80000,2.20000,0.00000  #   1
*vertex,29.30000,2.20000,0.00000  #   2
*vertex,30.00000,2.20000,0.00000  #   3
*vertex,30.00000,2.80000,0.00000  #   4
*vertex,30.00000,5.10000,0.00000  #   5
*vertex,29.20000,5.10000,0.00000  #   6
*vertex,28.20000,5.10000,0.00000  #   7
*vertex,28.20000,4.30000,0.00000  #   8
*vertex,28.20000,3.50000,0.00000  #   9
*vertex,27.80000,3.50000,0.00000  #  10
*vertex,27.80000,2.20000,2.51500  #  11
*vertex,29.30000,2.20000,2.51500  #  12
*vertex,30.00000,2.20000,2.51500  #  13
*vertex,30.00000,2.80000,2.51500  #  14
*vertex,30.00000,5.10000,2.51500  #  15
*vertex,29.20000,5.10000,2.51500  #  16
*vertex,28.20000,5.10000,2.51500  #  17
*vertex,28.20000,4.30000,2.51500  #  18
*vertex,28.20000,3.50000,2.51500  #  19
*vertex,27.80000,3.50000,2.51500  #  20
*vertex,27.90000,2.20000,1.06800  #  21
*vertex,27.90000,2.20000,2.13600  #  22
*vertex,29.20000,2.20000,1.06800  #  23
*vertex,29.20000,2.20000,2.13600  #  24
*vertex,28.20000,4.50000,0.00000  #  25
*vertex,28.20000,5.10000,2.10000  #  26
*vertex,28.20000,4.50000,2.10000  #  27
*vertex,28.06000,2.20000,1.22800  #  28
*vertex,29.04000,2.20000,1.22800  #  29
*vertex,29.04000,2.20000,1.97600  #  30
*vertex,28.06000,2.20000,1.97600  #  31
*vertex,27.80000,2.20000,0.20000  #  32
*vertex,29.30000,2.20000,0.20000  #  33
*vertex,30.00000,2.20000,0.20000  #  34
# 
# tag, number of vertices followed by list of associated vert
*edges,10,32,33,12,11,22,24,23,21,22,11  #   1
*edges,4,33,34,13,12  #   2
*edges,5,3,4,14,13,34  #   3
*edges,4,4,5,15,14  #   4
*edges,4,5,6,16,15  #   5
*edges,5,6,7,26,17,16  #   6
*edges,6,25,8,18,17,26,27  #   7
*edges,4,8,9,19,18  #   8
*edges,4,9,10,20,19  #   9
*edges,5,10,1,32,11,20  #  10
*edges,10,11,12,13,14,15,16,17,18,19,20  #  11
*edges,11,1,10,9,8,25,7,6,5,4,3,2  #  12
*edges,10,21,28,31,30,29,28,21,23,24,22  #  13
*edges,4,7,25,27,26  #  14
*edges,4,28,29,30,31  #  15
*edges,6,1,2,3,34,33,32  #  16
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_walk,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,29,038  #   1 to A4_ki_fac:right_wlk
*surf,to_walk_b,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,29,005  #   2 to to_walk_b:right_wlk
*surf,to_a5kit_a,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,002,002  #   3 to to_lard:A5_kitchen
*surf,to_a5_kit_b,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,003,003  #   4 to to_a3_kit:A5_kitchen
*surf,to_liv_st,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   5 identical environment
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   6 identical environment
*surf,to_hall_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,005,005  #   7 to to_kitchen:A4_hall
*surf,to_linen_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   8 identical environment
*surf,to_linen_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   9 identical environment
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #  10 similar+-  -1dC &   0W rad
*surf,A4_kit_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #  11 identical environment
*surf,A4_kit_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  12 identical environment
*surf,A4_ki_frame,VERT,to_walk,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,29,039  #  13 to A4_ki_frame:right_wlk
*surf,door_d,VERT,-,DOOR,BIDIR,door,OPAQUE,ANOTHER,24,015  #  14 to door_d:A4_hall
*surf,A4_ki_glass,VERT,A4_ki_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,29,040  #  15 to A4_ki_glass:right_wlk
*surf,A4_ki_noPIR,VERT,-,GRILL,EXTRACT,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,29,041  #  16 to A4_ki_noPIR:right_wlk
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 12,     5.74 0  # zone base list
