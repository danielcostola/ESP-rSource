*Geometry 1.1,GEN,A6_kitchen # tag version, format, zone name
*date Mon Aug  5 16:25:24 2024  # latest file modification 
A6_kitchen describes kitchen for A6
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,38.40000,7.50000,0.00000  #   1
*vertex,37.80000,7.50000,0.00000  #   2
*vertex,36.20000,7.50000,0.00000  #   3
*vertex,36.20000,9.90000,0.00000  #   4
*vertex,36.20000,11.50000,0.00000  #   5
*vertex,38.40000,11.50000,0.00000  #   6
*vertex,38.40000,10.50000,0.00000  #   7
*vertex,38.40000,8.10000,0.00000  #   8
*vertex,38.40000,7.50000,2.51500  #   9
*vertex,37.80000,7.50000,2.51500  #  10
*vertex,36.20000,7.50000,2.51500  #  11
*vertex,36.20000,9.90000,2.51500  #  12
*vertex,36.20000,11.50000,2.51500  #  13
*vertex,38.40000,11.50000,2.51500  #  14
*vertex,38.40000,10.50000,2.51500  #  15
*vertex,38.40000,8.10000,2.51500  #  16
*vertex,38.40000,10.30000,0.00000  #  17
*vertex,38.40000,10.30000,2.10000  #  18
*vertex,38.40000,9.60000,0.00000  #  19
*vertex,38.40000,9.60000,2.10000  #  20
*vertex,36.50000,11.50000,1.06800  #  21
*vertex,36.50000,11.50000,2.13600  #  22
*vertex,37.90000,11.50000,1.06800  #  23
*vertex,37.90000,11.50000,2.13600  #  24
*vertex,37.74000,11.50000,1.22800  #  25
*vertex,36.66000,11.50000,1.22800  #  26
*vertex,36.66000,11.50000,1.97600  #  27
*vertex,37.74000,11.50000,1.97600  #  28
*vertex,38.20000,11.50000,0.50000  #  29
*vertex,38.00000,11.50000,0.50000  #  30
*vertex,38.00000,11.50000,0.70000  #  31
*vertex,38.20000,11.50000,0.70000  #  32
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,9,10  #   1
*edges,4,3,2,10,11  #   2
*edges,4,4,3,11,12  #   3
*edges,4,5,4,12,13  #   4
*edges,16,6,5,13,22,21,23,31,30,29,32,31,23,24,22,13,14  #   5
*edges,4,7,6,14,15  #   6
*edges,8,17,7,15,16,8,19,20,18  #   7
*edges,4,1,8,16,9  #   8
*edges,8,10,9,16,15,14,13,12,11  #   9
*edges,10,8,1,2,3,4,5,6,7,17,19  #  10
*edges,4,19,17,18,20  #  11
*edges,10,23,25,28,27,26,25,23,21,22,24  #  12
*edges,4,25,26,27,28  #  13
*edges,4,29,30,31,32  #  14
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,33,006  #   1 to to_kitch:A6_hall
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,35,005  #   2 to to_kitch:A6_store
*surf,to_A2_bed,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,006,006  #   3 to to_a1_kit:A5_bed
*surf,to_balc,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,46,006  #   4 to A6_to_balc:A5_balc
*surf,bk_facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,000,000  #   5 external
*surf,to_liv_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,37,006  #   6 to to_larder:A6_living
*surf,to_liv_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,37,005  #   7 to to_kit_b:A6_living
*surf,to_liv_c,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,37,004  #   8 to to_kit_a:A6_living
*surf,A1_kit_ceil,CEIL,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   9 identical environment
*surf,A1_kit_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  10 identical environment
*surf,door_a,VERT,to_liv_b,DOOR,BIDIR,door,OPAQUE,ANOTHER,37,014  #  11 to door_b:A6_living
*surf,A6_ki_frame,VERT,bk_facade,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,EXTERIOR,000,000  #  12 external
*surf,A6_ki_glass,VERT,A6_ki_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,EXTERIOR,000,000  #  13 external
*surf,extract,VERT,bk_facade,GRILL,EXTRACT,steel_gr_5mm,OPAQUE,EXTERIOR,000,000  #  14 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,     8.80 0  # zone base list
