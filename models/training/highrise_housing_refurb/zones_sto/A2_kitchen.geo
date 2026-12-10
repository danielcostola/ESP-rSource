*Geometry 1.1,GEN,A2_kitchen # tag version, format, zone name
*date Mon Aug  5 16:53:52 2024  # latest file modification 
A2_kitchen describes small kitchen in Apt 2 adj to walkway
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,11.50000,2.20000,0.00000  #   1
*vertex,13.70000,2.20000,0.00000  #   2
*vertex,13.70000,2.80000,0.00000  #   3
*vertex,13.70000,5.10000,0.00000  #   4
*vertex,12.90000,5.10000,0.00000  #   5
*vertex,11.90000,5.10000,0.00000  #   6
*vertex,11.90000,4.30000,0.00000  #   7
*vertex,11.90000,3.60000,0.00000  #   8
*vertex,11.50000,3.60000,0.00000  #   9
*vertex,11.50000,2.20000,2.51500  #  10
*vertex,13.70000,2.20000,2.51500  #  11
*vertex,13.70000,2.80000,2.51500  #  12
*vertex,13.70000,5.10000,2.51500  #  13
*vertex,12.90000,5.10000,2.51500  #  14
*vertex,11.90000,5.10000,2.51500  #  15
*vertex,11.90000,4.30000,2.51500  #  16
*vertex,11.90000,3.60000,2.51500  #  17
*vertex,11.50000,3.60000,2.51500  #  18
*vertex,12.80000,5.10000,0.00000  #  19
*vertex,12.80000,5.10000,2.10000  #  20
*vertex,12.20000,5.10000,0.00000  #  21
*vertex,12.20000,5.10000,2.10000  #  22
*vertex,11.70000,2.20000,1.06800  #  23
*vertex,11.70000,2.20000,2.13600  #  24
*vertex,13.10000,2.20000,1.06800  #  25
*vertex,13.10000,2.20000,2.13600  #  26
*vertex,11.90000,4.40000,0.00000  #  27
*vertex,11.90000,5.00000,0.00000  #  28
*vertex,11.90000,5.00000,2.10000  #  29
*vertex,11.90000,4.40000,2.10000  #  30
*vertex,11.86000,2.20000,1.22800  #  31
*vertex,12.94000,2.20000,1.22800  #  32
*vertex,12.94000,2.20000,1.97600  #  33
*vertex,11.86000,2.20000,1.97600  #  34
*vertex,11.50000,2.20000,0.20000  #  35
*vertex,13.70000,2.20000,0.20000  #  36
# 
# tag, number of vertices followed by list of associated vert
*edges,10,35,36,11,10,24,26,25,23,24,10  #   1
*edges,5,2,3,12,11,36  #   2
*edges,4,3,4,13,12  #   3
*edges,4,4,5,14,13  #   4
*edges,8,5,19,20,22,21,6,15,14  #   5
*edges,8,6,28,29,30,27,7,16,15  #   6
*edges,4,7,8,17,16  #   7
*edges,4,8,9,18,17  #   8
*edges,5,9,1,35,10,18  #   9
*edges,9,10,11,12,13,14,15,16,17,18  #  10
*edges,13,1,9,8,7,27,28,6,21,19,5,4,3,2  #  11
*edges,4,19,21,22,20  #  12
*edges,10,23,31,34,33,32,31,23,25,26,24  #  13
*edges,4,28,27,30,29  #  14
*edges,4,31,32,33,34  #  15
*edges,4,1,2,36,35  #  16
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_walkway,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,22,013  #   1 to ti_a2_kit:left_galery
*surf,to_lard,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,009,009  #   2 to to_linen:A3_kitchen
*surf,to_a3_kit,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,008,008  #   3 to to_a2kit:A3_kitchen
*surf,to_wardr,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #   4 identical environment
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   5 identical environment
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,09,006  #   6 to to_kitchen:A2_hall
*surf,to_linen,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   7 identical environment
*surf,to_linen_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   8 identical environment
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   9 similar+-  -1dC &   0W rad
*surf,A2_kit_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #  10 identical environment
*surf,A2_kit_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  11 identical environment
*surf,door_a,VERT,to_store,-,-,door,OPAQUE,SIMILAR,000,000  #  12 identical environment
*surf,frame_A2_kit,VERT,to_walkway,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,22,038  #  13 to frame_A2_kit:left_galery
*surf,door_d,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,09,017  #  14 to door_d:A2_hall
*surf,A2_ki_glass,VERT,frame_A2_kit,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,22,039  #  15 to A2_ki_glass:left_galery
*surf,to_walk_noPI,VERT,-,GRILL,EXTRACT,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,22,040  #  16 to A2_k_noPI:left_galery
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 11,     5.78 0  # zone base list
