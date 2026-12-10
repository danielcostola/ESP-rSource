*Geometry 1.1,GEN,A5_kitchen # tag version, format, zone name
*date Thu Oct 19 15:38:17 2023  # latest file modification 
A5_kitchen describes kitchen in apt A5
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,32.50000,2.20000,0.00000  #   1
*vertex,30.30000,2.20000,0.00000  #   2
*vertex,30.30000,2.80000,0.00000  #   3
*vertex,30.30000,5.10000,0.00000  #   4
*vertex,31.10000,5.10000,0.00000  #   5
*vertex,32.10000,5.10000,0.00000  #   6
*vertex,32.10000,4.30000,0.00000  #   7
*vertex,32.10000,3.60000,0.00000  #   8
*vertex,32.50000,3.60000,0.00000  #   9
*vertex,32.50000,2.20000,2.51500  #  10
*vertex,30.30000,2.20000,2.51500  #  11
*vertex,30.30000,2.80000,2.51500  #  12
*vertex,30.30000,5.10000,2.51500  #  13
*vertex,31.10000,5.10000,2.51500  #  14
*vertex,32.10000,5.10000,2.51500  #  15
*vertex,32.10000,4.30000,2.51500  #  16
*vertex,32.10000,3.60000,2.51500  #  17
*vertex,32.50000,3.60000,2.51500  #  18
*vertex,31.20000,5.10000,0.00000  #  19
*vertex,31.20000,5.10000,2.10000  #  20
*vertex,31.80000,5.10000,0.00000  #  21
*vertex,31.80000,5.10000,2.10000  #  22
*vertex,32.30000,2.20000,1.06800  #  23
*vertex,32.30000,2.20000,2.13600  #  24
*vertex,30.90000,2.20000,1.06800  #  25
*vertex,30.90000,2.20000,2.13600  #  26
*vertex,32.10000,4.40000,0.00000  #  27
*vertex,32.10000,5.00000,0.00000  #  28
*vertex,32.10000,5.00000,2.10000  #  29
*vertex,32.10000,4.40000,2.10000  #  30
*vertex,31.06000,2.20000,1.22800  #  31
*vertex,32.14000,2.20000,1.22800  #  32
*vertex,32.14000,2.20000,1.97600  #  33
*vertex,31.06000,2.20000,1.97600  #  34
# 
# tag, number of vertices followed by list of associated vert
*edges,10,2,1,10,24,23,25,26,24,10,11  #   1
*edges,4,3,2,11,12  #   2
*edges,4,4,3,12,13  #   3
*edges,4,5,4,13,14  #   4
*edges,8,19,5,14,15,6,21,22,20  #   5
*edges,8,28,6,15,16,7,27,30,29  #   6
*edges,4,8,7,16,17  #   7
*edges,4,9,8,17,18  #   8
*edges,4,1,9,18,10  #   9
*edges,9,11,10,18,17,16,15,14,13,12  #  10
*edges,13,9,1,2,3,4,5,19,21,6,28,27,7,8  #  11
*edges,4,21,19,20,22  #  12
*edges,10,25,31,34,33,32,31,25,23,24,26  #  13
*edges,4,27,28,29,30  #  14
*edges,4,31,32,33,34  #  15
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_walkway,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,29,042  #   1 ||< A5_ki_fac:right_wlk
*surf,to_lard,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,003,003  #   2 ||< to_a5kit_a:A4_kitchen
*surf,to_a3_kit,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,004,004  #   3 ||< to_a5_kit_b:A4_kitchen
*surf,to_wardr,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 ||< identical environment
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   5 ||< identical environment
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,38,006  #   6 ||< to_kitchen:A5_hall
*surf,to_linen,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   7 ||< identical environment
*surf,to_linen_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   8 ||< identical environment
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   9 ||< similar+-  -1dC &   0W rad
*surf,A2_kit_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #  10 ||< identical environment
*surf,A2_kit_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  11 ||< identical environment
*surf,door_a,VERT,to_store,-,-,door,OPAQUE,SIMILAR,000,000  #  12 ||< identical environment
*surf,A5_ki_frame,VERT,to_walkway,GRILL,EXTRACT,PVC_fr_1.8u,OPAQUE,ANOTHER,29,043  #  13 ||< A5_ki_frame:right_wlk
*surf,door_d,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,38,017  #  14 ||< door_d:A5_hall
*surf,A5_ki_glass,VERT,A5_ki_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,29,044  #  15 ||< A5_ki_glass:right_wlk
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 11,     5.78 0  # zone base list
