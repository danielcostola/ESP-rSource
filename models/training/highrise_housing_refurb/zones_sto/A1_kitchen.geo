*Geometry 1.1,GEN,A1_kitchen # tag version, format, zone name
*date Mon Aug  5 16:24:24 2024  # latest file modification 
A1_kitchen describes kitchen larder in Apt 1
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,5.60000,7.50000,0.00000  #   1
*vertex,6.20000,7.50000,0.00000  #   2
*vertex,7.80000,7.50000,0.00000  #   3
*vertex,7.80000,9.90000,0.00000  #   4
*vertex,7.80000,11.50000,0.00000  #   5
*vertex,5.60000,11.50000,0.00000  #   6
*vertex,5.60000,10.50000,0.00000  #   7
*vertex,5.60000,8.10000,0.00000  #   8
*vertex,5.60000,7.50000,2.51500  #   9
*vertex,6.20000,7.50000,2.51500  #  10
*vertex,7.80000,7.50000,2.51500  #  11
*vertex,7.80000,9.90000,2.51500  #  12
*vertex,7.80000,11.50000,2.51500  #  13
*vertex,5.60000,11.50000,2.51500  #  14
*vertex,5.60000,10.50000,2.51500  #  15
*vertex,5.60000,8.10000,2.51500  #  16
*vertex,5.60000,10.30000,0.00000  #  17
*vertex,5.60000,10.30000,2.10000  #  18
*vertex,5.60000,9.60000,0.00000  #  19
*vertex,5.60000,9.60000,2.10000  #  20
*vertex,7.50000,11.50000,1.06800  #  21
*vertex,7.50000,11.50000,2.13600  #  22
*vertex,6.10000,11.50000,1.06800  #  23
*vertex,6.10000,11.50000,2.13600  #  24
*vertex,7.34000,11.50000,1.22800  #  25
*vertex,6.26000,11.50000,1.22800  #  26
*vertex,6.26000,11.50000,1.97600  #  27
*vertex,7.34000,11.50000,1.97600  #  28
*vertex,7.60000,11.50000,0.70000  #  29
*vertex,7.40000,11.50000,0.70000  #  30
*vertex,7.40000,11.50000,0.90000  #  31
*vertex,7.60000,11.50000,0.90000  #  32
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,10,9  #   1
*edges,4,2,3,11,10  #   2
*edges,4,3,4,12,11  #   3
*edges,4,4,5,13,12  #   4
*edges,16,5,6,14,13,22,24,23,21,31,30,29,32,31,21,22,13  #   5
*edges,4,6,7,15,14  #   6
*edges,8,7,17,18,20,19,8,16,15  #   7
*edges,4,8,1,9,16  #   8
*edges,8,9,10,11,12,13,14,15,16  #   9
*edges,10,1,8,19,17,7,6,5,4,3,2  #  10
*edges,4,17,19,20,18  #  11
*edges,10,21,25,28,27,26,25,21,23,24,22  #  12
*edges,4,25,26,27,28  #  13
*edges,4,29,30,31,32  #  14
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,04,009  #   1 to to_kitch:A1_hall
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,06,005  #   2 to to_kitch:A1_store
*surf,to_A2_bed,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,006,006  #   3 to to_a1_kit:A2_bed
*surf,to_balc,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,44,001  #   4 to to_balc:A2_balc
*surf,bk_facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,000,000  #   5 external
*surf,to_liv_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,08,006  #   6 to to_larder:A1_liv
*surf,to_liv_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,08,005  #   7 to to_kit_b:A1_liv
*surf,to_liv_c,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,08,004  #   8 to to_kit_a:A1_liv
*surf,A1_kit_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   9 identical environment
*surf,A1_kit_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  10 identical environment
*surf,door_a,VERT,to_liv_b,DOOR,BIDIR,door,OPAQUE,ANOTHER,08,014  #  11 to door_b:A1_liv
*surf,frame,VERT,bk_facade,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,EXTERIOR,000,000  #  12 external
*surf,kit_glaze,VERT,frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,EXTERIOR,000,000  #  13 external
*surf,extract,VERT,bk_facade,GRILL,EXTRACT,steel_gr_3mm,OPAQUE,EXTERIOR,000,000  #  14 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,     8.80 0  # zone base list
